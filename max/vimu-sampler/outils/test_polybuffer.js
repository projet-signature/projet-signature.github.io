// test_polybuffer.js — vérifie dans Max ce que vimu_panel.js 0.2 suppose de PolyBuffer, Folder et File
// Objet : [v8 test_polybuffer.js], avec un [polybuffer~ testpb] dans le même patch.
// Version du 04.12.2026 15:40
//
// Messages :
//   test <dossier>     liste le dossier (Folder), charge 3 sons avec PolyBuffer.append, affiche count et dump()
//   dumppb             affiche dump() et getbufferlist() de testpb
//   chercher <nom>     cherche un fichier par son nom dans les chemins de recherche de Max (File)
//   vider              PolyBuffer.clear()
// Tout s'affiche dans la fenêtre Max : la copier et l'envoyer à Claude.

autowatch = 1;
inlets = 1;
outlets = 1;

var SELF = this;
var EXT = /\.(wav|wave|aif|aiff|aifc|flac|mp3|m4a|caf|ogg)$/i;

function p(s) { post('TEST · ' + s + '\n'); }
function show(x) { try { return JSON.stringify(x); } catch (e) { return String(x); } }
function pb() { return new PolyBuffer('testpb'); }

function loadbang() {
    p('test_polybuffer.js du 04.12.2026 15:40 · Max ' + (typeof max !== 'undefined' ? max.version : '?'));
    try { p('patcher.filepath = ' + SELF.patcher.filepath); } catch (e) { p('patcher.filepath : ' + e); }
}

function test() {
    var path = arrayfromargs(arguments).join(' ');
    p('---------------- test ' + path);
    var t0 = Date.now(), files = [], fo;
    try { fo = new Folder(path); } catch (e) { p('Folder : erreur ' + e); return; }
    p('Folder.count = ' + fo.count + ' · pathname = ' + fo.pathname);
    fo.typelist = [];
    var n = 0;
    while (!fo.end) {
        if (n < 12) p('  ' + show(String(fo.filename)) + ' · filetype ' + show(String(fo.filetype)) + ' · extension ' + show(String(fo.extension)));
        if (EXT.test(String(fo.filename))) files.push(String(fo.filename));
        n++;
        fo.next();
    }
    fo.close();
    p(n + ' éléments, ' + files.length + ' sons, ' + (Date.now() - t0) + ' ms');
    var base = path.replace(/\/+$/, '') + '/';
    var b = pb();
    p('PolyBuffer avant : count = ' + show(b.count) + ' (typeof ' + typeof b.count + ')');
    for (var i = 0; i < Math.min(3, files.length); i++) {
        var t1 = Date.now();
        try { b.append(base + files[i]); } catch (e) { p('append : erreur ' + e); }
        p('append ' + files[i] + ' → count = ' + show(b.count) + ' (' + (Date.now() - t1) + ' ms)');
    }
    dumppb();
    p('dossier inexistant : ');
    try { var f2 = new Folder(base + 'xyz_inexistant'); p('  count = ' + f2.count + ' · end = ' + f2.end); f2.close(); } catch (e) { p('  erreur ' + e); }
}

function dumppb() {
    var b = pb(), d;
    try { d = b.dump(); } catch (e) { p('dump : erreur ' + e); return; }
    p('dump() : typeof ' + typeof d + ' · tableau ' + Array.isArray(d) + ' · longueur ' + (d ? d.length : '-'));
    p('dump() = ' + show(d));
    try { p('getbufferlist() = ' + show(b.getbufferlist())); } catch (e) { p('getbufferlist : erreur ' + e); }
}

function chercher() {
    var name = arrayfromargs(arguments).join(' ');
    try {
        var f = new File(name, 'read');
        p('chercher ' + name + ' → isopen ' + f.isopen + ' · foldername ' + show(String(f.foldername)) + ' · filename ' + show(String(f.filename)));
        f.close();
    } catch (e) { p('File : erreur ' + e); }
}

function vider() { pb().clear(); p('vidé, count = ' + pb().count); }
