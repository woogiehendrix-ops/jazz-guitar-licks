const JGA = require('../assets/js/theory.js');
const cases = [
  ['Dm7','G7','Cmaj7','A7alt'],
  ['Bbm7','Eb7','Abmaj7'],
  ['Gm7b5','C7alt','Fm7'],
  ['A7','Abmaj7'],
  ['Bdim7','Bbm7'],
  ['Fm7','Bbm7','Eb7','Abmaj7','Dbmaj7','Dm7','G7','Cmaj7'],
  ['Cm7','Fm7','Bb7','Ebmaj7'],
  ['Emaj7','C7alt','Fm7'],
  ['Am7','D7','Gmaj7','F#m7','B7','Emaj7'],
];
const out = cases.map(c => {
  const r = JGA.analyze(c);
  return {
    input: c.join(' '),
    key: r.key.center,
    conf: r.key.confidence,
    chords: r.chords.map(x => [x.roman, x.scale, x.guide_tones.join('/'), x.function]),
    patterns: r.patterns.map(p => p.type + '|' + p.label),
  };
});
console.log(JSON.stringify(out, null, 2));
