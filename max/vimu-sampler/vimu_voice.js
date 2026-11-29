// vimu_voice.js — logique d'une voix : rotation de la main -> lecture d'un son
// Pour [v8] (Max 9) ou [js] (syntaxe ES5).
//
// Entree : la liste /vimu/<capteur> de virtual_imu (22 valeurs), et des messages de reglage :
//   mode 1|2|3        1 main-bouton, 2 archet, 3 declenchement
//   sample <i>        son choisi (0 = premier son du dossier)
//   count <n>         nombre de sons charges (pour le hasard)
//   buf <nom>         nom du polybuffer~ (defaut sons)
//   ref <°/s>         rotation qui donne une vitesse de lecture 1 (defaut 180)
//   dead <°/s>        bruit de rotation au repos ignore (defaut 25)
//   seuil <0-1>       mode 3 : enveloppe qui declenche (defaut 0.3)
//   onset <0-1>       mode 2 : enveloppe qui marque un nouveau geste (defaut 0.05)
//   lacher <ms>       mode 1 : ralentissement quand la main s'ouvre (defaut 1500)
//   random 0|1        modes 2 et 3 : son au hasard a chaque nouveau geste
//   relance 0|1       mode 2 : repartir du debut du son a chaque nouveau geste
//   fixe 0|1          mode 1 : toujours lire en avant (sinon le sens suit la rotation)
//   porte 0|1|2       modes 2 et 3 : aucune, main fermee, main ouverte
//
// Sorties :
//   0 : <vitesse> <ms>   vers [line~] -> vitesse de lecture de groove~
//   1 : <gain> <ms>      vers [line~] -> volume
//   2 : messages pour groove~ : position (ms), set <buffer>, loop 0|1
//   3 : infos (affichage)

autowatch = 1;
inlets = 1;
outlets = 4;

// indices dans la liste de virtual_imu
var I_GX = 9, I_GY = 10, I_GZ = 11, I_ROT = 14, I_ENV = 15, I_CLOSED = 18, I_VALID = 21;

var curMode = 1, sampleIdx = 0, count = 0, bufName = "sons";
var ref = 180, dead = 25, seuilTrig = 0.3, onsetLevel = 0.05, lacherMs = 1500;
var randomOn = 0, relanceOn = 1, fixeOn = 0, porteMode = 0;

var wasClosed = 0, wasActive = 0, armed = 1, lastTrig = -1e9, lastSign = 1, valid = 1;

function now() { return new Date().getTime(); }

function info() { outlet(3, arrayfromargs(arguments)); }

function setBuffer(i) {
    sampleIdx = Math.max(0, Math.floor(i));
    outlet(2, "set", bufName + "." + (sampleIdx + 1));
}

function pickNext() {
    if (randomOn && count > 1) {
        var j = Math.floor(Math.random() * count);
        if (j === sampleIdx) j = (j + 1) % count;
        setBuffer(j);
    }
}

function gateOk(closed) {
    if (porteMode === 1) return closed === 1;
    if (porteMode === 2) return closed === 0;
    return true;
}

// ---------- reglages ----------

function mode(v) {
    curMode = Math.max(1, Math.min(3, Math.floor(v)));
    wasActive = 0; armed = 1; wasClosed = 0;
    outlet(1, 0, 100);
    if (curMode === 1) { outlet(2, "loop", 1); outlet(0, 0, 50); }
    if (curMode === 2) { outlet(2, "loop", 1); outlet(0, 1, 50); }
    if (curMode === 3) { outlet(2, "loop", 0); outlet(0, 1, 50); }
    info("mode", ["bouton", "archet", "declenchement"][curMode - 1]);
}
function sample(i) { setBuffer(i); }
function buf(name) { bufName = String(name); setBuffer(sampleIdx); }

// messages a un argument (noms courts)
function anything() {
    var a = arrayfromargs(arguments), v = a.length ? a[0] : 0;
    switch (messagename) {
        case "count":   count = Math.max(0, Math.floor(v)); break;
        case "ref":     ref = Math.max(1, v); break;
        case "dead":    dead = Math.max(0, v); break;
        case "seuil":   seuilTrig = Math.max(0, Math.min(1, v)); break;
        case "onset":   onsetLevel = Math.max(0, Math.min(1, v)); break;
        case "lacher":  lacherMs = Math.max(0, v); break;
        case "random":  randomOn = v ? 1 : 0; break;
        case "relance": relanceOn = v ? 1 : 0; break;
        case "fixe":    fixeOn = v ? 1 : 0; break;
        case "porte":   porteMode = Math.max(0, Math.min(2, Math.floor(v))); break;
        default: post("vimu_voice : message inconnu " + messagename + "\n");
    }
}

// ---------- donnees de virtual_imu ----------

function list() {
    var d = arrayfromargs(arguments);
    if (d.length <= I_VALID) return;
    var gx = d[I_GX], gy = d[I_GY], gz = d[I_GZ];
    var rot = Math.max(0, d[I_ROT] - dead);        // rotation totale, bruit retire
    var env = d[I_ENV], closed = d[I_CLOSED] ? 1 : 0;

    if (!d[I_VALID]) {                              // main perdue : on s'efface
        if (valid) { outlet(1, 0, 300); info("main perdue"); }
        valid = 0;
        return;
    }
    valid = 1;

    if (curMode === 1) {
        // main-bouton : main fermee = on tient le son, la rotation le fait defiler
        if (closed) {
            // sens : celui de l'axe qui tourne le plus (avec un peu d'hysteresis)
            var ax = Math.abs(gx), ay = Math.abs(gy), az = Math.abs(gz), g = gx;
            if (ay >= ax && ay >= az) g = gy; else if (az >= ax && az >= ay) g = gz;
            if (Math.abs(g) > dead) lastSign = g >= 0 ? 1 : -1;
            var rate = (fixeOn ? 1 : lastSign) * rot / ref;
            outlet(0, rate, 50);
            outlet(1, Math.min(1, Math.abs(rate) / 0.15), 50);
            if (!wasClosed) info("saisi");
        } else if (wasClosed) {
            // lacher : le son continue sur sa lancee puis s'arrete
            outlet(0, 0, lacherMs);
            outlet(1, 0, lacherMs);
            info("lache");
        }
        wasClosed = closed;
        return;
    }

    var ok = gateOk(closed);

    if (curMode === 2) {
        // archet : le son tourne en boucle, son volume suit l'enveloppe de rotation
        var active = ok && env > onsetLevel;
        if (active && !wasActive) {
            pickNext();
            if (relanceOn) outlet(2, 0);
            info("geste");
        }
        outlet(1, ok ? env : 0, 40);
        wasActive = active;
        return;
    }

    if (curMode === 3) {
        // declenchement : un geste de rotation franc lance le son entier
        if (env < seuilTrig * 0.5) armed = 1;          // hysteresis : il faut redescendre
        if (ok && armed && env >= seuilTrig && now() - lastTrig > 150) {
            armed = 0; lastTrig = now();
            pickNext();
            outlet(2, 0);
            outlet(0, 1, 0);
            var gain = Math.max(0.2, Math.min(1, rot / (2 * ref)));
            outlet(1, gain, 10);
            info("declenche", Math.round(gain * 100) / 100);
        }
    }
}

function loadbang() { setBuffer(sampleIdx); }
