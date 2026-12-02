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
//   relance 0|1       modes 1 et 2 : repartir du debut du son a chaque nouvelle prise / nouveau geste
//   vmin <v>          mode 1 : vitesse min quand la main tourne (defaut 0 = aucune)
//   vmax <v>          mode 1 : vitesse max (defaut 2 = une octave au-dessus)
//   arret vitesse|volume  mode 1 : le son s'arrete en ralentissant (vitesse, defaut)
//                     ou en baissant le volume sans changer la hauteur (volume)
//   hyst <0-1>        mode 1 : le son demarre au-dessus de dead et s'arrete sous dead x hyst (defaut 0.7)
//   courbe oct|lin    mode 1 : oct (defaut) = de dead a dead + rotmax, la vitesse va de vmin a vmax
//                     regulierement en hauteur (vmin doit etre > 0, sinon courbe lineaire depuis 0) ;
//                     lin = ancien calcul, vitesse = rotation / ref, bornee par vmin et vmax
//   rotmax <deg/s>    mode 1, courbe oct : rotation au-dela de dead qui donne vmax (defaut 360)
//   inertie <ms>      mode 1 : la vitesse rejoint celle du geste en ~ce temps, lissage en hauteur (defaut 0)
//   fixe 0|1          mode 1 : toujours lire en avant (sinon le sens suit la rotation)
//   porte 0|1|2       aucune, main fermee, main ouverte
//                     mode 1 : main qui joue (0 = fermee, comme 1) ; modes 2 et 3 : main qui autorise
//
// Sorties :
//   0 : <vitesse> <ms>   vers [line~] -> vitesse de lecture de groove~
//   1 : <gain> <ms>      vers [line~] -> volume
//   2 : messages pour groove~ : position (ms), set <buffer>, loop 0|1
//   3 : infos (affichage)

autowatch = 1;

// numero de version : affiche dans la fenetre Max a chaque (re)chargement du fichier,
// et dans la case d'infos de la voix au chargement du patch ou avec le message « version »
var VERSION = "0.4 · 2026-12-02 · mode 1 : courbe en octaves, inertie";
post("vimu_voice.js " + VERSION + "\n");
inlets = 1;
outlets = 4;

// indices dans la liste de virtual_imu
var I_GX = 9, I_GY = 10, I_GZ = 11, I_ROT = 14, I_ENV = 15, I_CLOSED = 18, I_VALID = 21;

var curMode = 1, sampleIdx = 0, count = 0, bufName = "sons";
var ref = 180, dead = 25, seuilTrig = 0.3, onsetLevel = 0.05, lacherMs = 1500;
var courbeOct = 1, rotMax = 360, inertieMs = 0, smoothLog = null, lastT = 0;
var vMin = 0, vMax = 2, arretVolume = 0, hystF = 0.7, moving = 0, lastRate = 1;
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
    wasActive = 0; armed = 1; wasClosed = 0; moving = 0; smoothLog = null;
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
        case "vmin":    vMin = Math.max(0, v); break;
        case "vmax":    vMax = Math.max(0.01, v); break;
        case "arret":   arretVolume = (v === "volume" || v === 1) ? 1 : 0;
                        info("arret", arretVolume ? "volume" : "vitesse"); break;
        case "courbe":  courbeOct = (v === "lin" || v === 0) ? 0 : 1;
                        info("courbe", courbeOct ? "oct" : "lin"); break;
        case "rotmax":  rotMax = Math.max(1, v); break;
        case "inertie": inertieMs = Math.max(0, v); break;
        case "hyst":    hystF = Math.max(0, Math.min(1, v)); break;
        case "fixe":    fixeOn = v ? 1 : 0; break;
        case "version": info("version", VERSION); break;
        case "dump":    dump(); break;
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
        // main-bouton : la main qui joue (fermee par defaut, ouverte si porte 2) tient le son,
        // la rotation le fait defiler ; l'autre etat de la main le lache
        var holding = (porteMode === 2) ? (closed === 0) : (closed === 1);
        if (holding) {
            // sens : celui de l'axe qui tourne le plus (avec un peu d'hysteresis)
            var ax = Math.abs(gx), ay = Math.abs(gy), az = Math.abs(gz), g = gx;
            if (ay >= ax && ay >= az) g = gy; else if (az >= ax && az >= ay) g = gz;
            if (Math.abs(g) > dead) lastSign = g >= 0 ? 1 : -1;
            // en mouvement ou non, avec hysteresis : demarre au-dessus de dead, s'arrete sous dead x hyst
            var raw = d[I_ROT];
            if (!moving && raw > dead) moving = 1;
            else if (moving && raw < dead * hystF) moving = 0;
            var speed = 0;
            if (moving) {
                var hi = Math.max(vMin, vMax);
                if (courbeOct && vMin > 0) {
                    var x = Math.min(1, rot / rotMax);                  // 0..1 sur la course du geste
                    speed = vMin * Math.pow(hi / vMin, x);              // regulier en hauteur
                } else if (courbeOct) {
                    speed = hi * Math.min(1, rot / rotMax);             // vmin = 0 : lineaire depuis 0
                } else {
                    speed = Math.min(Math.max(rot / ref, vMin), hi);    // ancien calcul, borne
                }
                // inertie : lissage de la hauteur (log2 de la vitesse), selon le temps reel
                if (speed > 0) {
                    var t = now(), lg = Math.log(speed) / Math.LN2;
                    if (smoothLog === null || inertieMs <= 0) smoothLog = lg;
                    else {
                        var a = Math.exp(-Math.max(0, t - lastT) / inertieMs);
                        smoothLog = a * smoothLog + (1 - a) * lg;
                    }
                    lastT = t;
                    speed = Math.pow(2, smoothLog);
                }
            } else {
                smoothLog = null;                                       // nouveau geste : pas de glissé depuis l'ancien
            }
            if (arretVolume) {
                // la hauteur ne bouge pas a l'arret : seul le volume s'eteint
                if (moving && speed > 0) lastRate = (fixeOn ? 1 : lastSign) * speed;   // sinon on garde la hauteur
                outlet(0, lastRate, 50);
                outlet(1, moving ? 1 : 0, 50);
            } else {
                var rate = (fixeOn ? 1 : lastSign) * speed;
                outlet(0, rate, 50);
                outlet(1, Math.min(1, Math.abs(rate) / 0.15), 50);
            }
            if (!wasClosed) {
                if (relanceOn) outlet(2, 0);          // nouvelle prise : debut du son
                info("saisi");
            }
        } else if (wasClosed) {
            // lacher : le son continue sur sa lancee puis s'arrete (en mode volume : seul le volume baisse)
            if (!arretVolume) outlet(0, 0, lacherMs);
            outlet(1, 0, lacherMs);
            moving = 0;
            info("lache");
        }
        wasClosed = holding ? 1 : 0;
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

// liste des reglages et de l'etat, dans la fenetre Max (et en resume dans la case d'infos)
function dump() {
    var modes = ["bouton", "archet", "declenchement"], portes = ["aucune", "fermee", "ouverte"];
    var l = [
        "vimu_voice.js " + VERSION,
        "  mode     " + curMode + " (" + modes[curMode - 1] + ")",
        "  sample   " + sampleIdx + " (" + bufName + "." + (sampleIdx + 1) + "), count " + count,
        "  ref      " + ref + " deg/s   dead " + dead + " deg/s",
        "  seuil    " + seuilTrig + "   onset " + onsetLevel + "   lacher " + lacherMs + " ms",
        "  courbe   " + (courbeOct ? "oct" : "lin") + "   rotmax " + rotMax + " deg/s   inertie " + inertieMs + " ms",
        "  vmin     " + vMin + "   vmax " + vMax + "   arret " + (arretVolume ? "volume" : "vitesse") + "   hyst " + hystF,
        "  random   " + randomOn + "   relance " + relanceOn + "   fixe " + fixeOn,
        "  porte    " + porteMode + " (" + portes[porteMode] + ")",
        "  etat     valid " + valid + "   tient " + wasClosed + "   actif " + wasActive +
            "   arme " + armed + "   sens " + lastSign + "   en mouvement " + moving
    ];
    for (var i = 0; i < l.length; i++) post(l[i] + "\n");
    info("mode", curMode, "ref", ref, "dead", dead, "seuil", seuilTrig, "onset", onsetLevel,
         "lacher", lacherMs, "courbe", (courbeOct ? "oct" : "lin"), "rotmax", rotMax, "inertie", inertieMs, "vmin", vMin, "vmax", vMax, "arret", (arretVolume ? "volume" : "vitesse"), "hyst", hystF, "random", randomOn, "relance", relanceOn, "fixe", fixeOn, "porte", porteMode);
}

function loadbang() { setBuffer(sampleIdx); info("version", VERSION); }
