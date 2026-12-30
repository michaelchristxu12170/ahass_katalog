// Disusun manual dari katalog suku cadang dealer (dicek Des 2026), bukan daftar resmi AHM.
// Baris bertanda CEK perlu dicocokkan. null = sampai sekarang.
typedef MotorSeed = (
  String nama,
  String sub,
  String kode,
  int mulai,
  int? selesai,
  String kategori,
);

const List<MotorSeed> daftarMotorAwal = [
  // Matic
  ('BeAT', 'Karburator', 'KVY', 2008, 2012, 'matic'),
  ('BeAT', 'FI', 'K25A', 2012, 2014, 'matic'),
  ('BeAT', 'eSP', 'K25G', 2015, 2016, 'matic'), // CEK: sumber menulis K25G-H
  ('BeAT POP', 'eSP', 'K61', 2014, 2020, 'matic'),
  ('BeAT', 'eSP', 'K81', 2016, 2019, 'matic'),
  ('BeAT', 'Street eSP', 'K81', 2016, 2019, 'matic'),
  ('BeAT', 'Sporty', 'K1A', 2020, 2024, 'matic'),
  ('BeAT', 'Street', 'K1A', 2020, 2024, 'matic'),
  ('BeAT', '', 'K1AL', 2024, null, 'matic'),
  ('BeAT', 'Street', 'K1AL', 2024, null, 'matic'),
  ('Scoopy', 'Karburator', 'KYT', 2010, 2013, 'matic'),
  ('Scoopy', 'FI', 'K16', 2013, 2015, 'matic'),
  ('Scoopy', 'eSP', 'K16', 2015, 2017, 'matic'),
  ('Scoopy', 'eSP', 'K93', 2017, 2018, 'matic'),
  ('Scoopy', 'eSP', 'K93H', 2018, 2020, 'matic'),
  ('Scoopy', 'eSP', 'K2F', 2020, 2024, 'matic'),
  ('Scoopy', '', 'K2FP', 2024, null, 'matic'), // CEK: tipe baru, satu sumber
  ('Vario', 'Karburator', 'KVB', 2006, 2009, 'matic'),
  ('Vario', 'CBS', 'KVBS', 2009, 2013, 'matic'),
  ('Vario 110', 'FI', 'K46', 2014, 2014, 'matic'), // CEK: rentang hanya 1 tahun
  ('Vario 110', 'eSP', 'K46H', 2015, 2019, 'matic'),
  ('Vario 125', 'Techno 1', 'KZRA', 2012, 2015, 'matic'),
  ('Vario 125', 'Techno 2', 'KZRJ', 2013, 2015, 'matic'),
  ('Vario 125', 'eSP', 'K60', 2015, 2018, 'matic'),
  ('Vario 125', 'eSP', 'K60R', 2018, 2022, 'matic'),
  ('Vario 125', '', 'K2V', 2022, null, 'matic'),
  ('Vario 125', '', 'K2VB', 2025, null, 'matic'), // CEK: tipe baru, satu sumber
  ('Vario 150', 'eSP', 'K59', 2015, 2018, 'matic'),
  ('Vario 150', 'eSP', 'K59J', 2018, 2022, 'matic'),
  ('Vario 160', '', 'K2S', 2022, null, 'matic'),
  (
    'Vario 160',
    'Evo',
    'K2SM',
    2026,
    null,
    'matic',
  ), // CEK: tipe baru, satu sumber
  ('Genio', '', 'K0J', 2019, 2022, 'matic'),
  ('Genio', '', 'K0JN', 2022, null, 'matic'),
  ('Spacy', 'FI', 'KZLN', 2011, 2018, 'matic'),
  ('Stylo 160', '', 'K3V', 2024, null, 'matic'),
  ('PCX 125', '', 'KWN', 2010, 2012, 'matic'),
  ('PCX 150', 'CBU', 'KZY', 2012, 2014, 'matic'), // CEK: label CBU dari saya
  ('PCX 150', '', 'K36J', 2014, 2018, 'matic'),
  ('PCX 150', '', 'K97', 2018, 2020, 'matic'),
  ('PCX 160', '', 'K1Z', 2021, 2024, 'matic'),
  ('PCX 160', '', 'K1ZV', 2024, null, 'matic'),
  ('ADV 150', '', 'K0W', 2019, 2022, 'matic'),
  ('ADV 160', '', 'K0WL', 2022, 2025, 'matic'),
  ('ADV 160', '', 'K0WW', 2025, null, 'matic'), // CEK: tipe baru, satu sumber
  // Bebek
  ('Revo', '110 FI', 'K03', 2014, null, 'bebek'),
  (
    'Blade 125',
    'FI',
    'K47',
    2014,
    2019,
    'bebek',
  ), // CEK: tahun perkiraan; katalog menulis April 2024
  ('Supra X 125', 'Helm-in', 'KYZ', 2011, 2019, 'bebek'),
  ('Supra X 125', 'FI', 'K41', 2014, null, 'bebek'),
  ('Supra GTR 150', '', 'K56F', 2016, 2018, 'bebek'),
  ('Supra GTR 150', '', 'K56W', 2019, null, 'bebek'),
  // Sport
  ('CS1', '', 'KWC', 2008, 2014, 'sport'),
  ('Verza 150', '', 'K18', 2013, 2018, 'sport'),
  ('CB150 Verza', '', 'K18H', 2018, null, 'sport'),
  ('CB150R', 'StreetFire', 'K15', 2012, 2015, 'sport'),
  ('CB150R', 'StreetFire', 'K15G', 2015, 2018, 'sport'),
  ('CB150R', 'StreetFire', 'K15M', 2018, 2021, 'sport'),
  ('CB150R', 'StreetFire', 'K15P', 2021, null, 'sport'),
  ('CB150X', '', 'K3BA', 2021, null, 'sport'),
  ('Sonic 150R', '', 'K56', 2015, null, 'sport'),
  ('CBR150R', '', 'K45A', 2014, 2016, 'sport'),
  ('CBR150R', '', 'K45G', 2016, 2018, 'sport'),
  ('CBR150R', '', 'K45N', 2018, 2021, 'sport'),
  ('CBR150R', '', 'K45R', 2021, null, 'sport'),
  ('CBR250RR', '', 'K64', 2016, 2020, 'sport'),
  ('CBR250RR', '', 'K64J', 2020, 2022, 'sport'),
  ('CBR250RR', '', 'K64N', 2022, null, 'sport'),
  ('CRF150L', '', 'K84', 2017, 2018, 'sport'),
  ('CRF150L', '', 'K84F', 2018, null, 'sport'),
];
