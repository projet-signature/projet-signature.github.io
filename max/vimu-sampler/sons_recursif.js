// sons_recursif.js : parcourt un dossier et ses sous-dossiers,
// envoie "append <chemin>" pour chaque fichier son trouvé
// Usage : [prepend read] -> [js sons_recursif.js] -> [polybuffer~ sons]
inlets = 1;
outlets = 2;   // 0 : vers polybuffer~   1 : nombre de sons trouvés
autowatch = 1;

var EXTENSIONS = ["wav", "aif", "aiff", "flac", "mp3", "m4a", "caf"];

function read(dossier) {
    outlet(0, "clear");            // vide le polybuffer~ avant de charger
    var n = parcourir(dossier);
    outlet(1, n);
}

function parcourir(dossier) {
    var f = new Folder(dossier);
    f.typelist = [];               // tous les types, dossiers compris
    var sousDossiers = [];
    var n = 0;

    while (!f.end) {
        var nom = f.filename;
        if (nom && nom.charAt(0) != ".") {          // ignore les fichiers cachés
            var chemin = f.pathname + "/" + nom;
            if (f.filetype == "fold") {
                sousDossiers.push(chemin);
            } else if (estUnSon(nom)) {
                outlet(0, "append", chemin);
                n++;
            }
        }
        f.next();
    }
    f.close();

    for (var i = 0; i < sousDossiers.length; i++) {
        n += parcourir(sousDossiers[i]);
    }
    return n;
}

function estUnSon(nom) {
    var ext = nom.split(".").pop().toLowerCase();
    return EXTENSIONS.indexOf(ext) >= 0;
}
