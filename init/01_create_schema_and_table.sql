CREATE SCHEMA IF NOT EXISTS SALAM AUTHORIZATION postgres;

CREATE TABLE IF NOT EXISTS SALAM.mahasiswa (
    id SERIAL PRIMARY KEY,
    nim VARCHAR(20) NOT NULL UNIQUE,
    nama VARCHAR(200) NOT NULL,
    email VARCHAR(200) UNIQUE,
    umur INT CHECK (umur >= 16),
    jurusan VARCHAR(100),
    kelas VARCHAR(20),
    angkatan INT,
    created_at TIMESTAMP DEFAULT now()
);

INSERT INTO SALAM.mahasiswa (nim, nama, email, umur, jurusan, kelas, angkatan) VALUES
('1237050116','Nazwa Nabilla Wijaya','nazwa.billa22@gmail.com',20,'Teknik Informatika','TI-A',2023),
('1237050117','Nazwa Zalfa','nazwa.zalfa22@gmail.com',20,'Teknik Informatika','TI-A',2023),
('1237050118','Naufal Jundillah','naufal.jundillah22@gmail.com',21,'Teknik Informatika','TI-A',2023),
('1237050119','Indrawan Saputra','indrawan.saputra22@gmail.com',21,'Teknik Informatika','TI-A',2023),
('1237050120','Khoirul Anam Nur Cahyo','anam.nurcahyo22@gmail.com',22,'Teknik Informatika','TI-A',2023),
('1237050121','Yardo','yardo22@gmail.com',22,'Teknik Informatika','TI-A',2023)
ON CONFLICT (nim) DO NOTHING;
