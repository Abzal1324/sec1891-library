-- postgres, fresh database. Keep this connection for verification.
BEGIN;
CREATE TEMP TABLE exam_key(k text NOT NULL);
INSERT INTO exam_key SELECT encode(public.gen_random_bytes(32),'hex');
INSERT INTO lib.reader
 SELECT n,'R-00'||n,
 public.pgp_sym_encrypt('+7000000000'||n,k,'cipher-algo=aes256'),
 public.pgp_sym_encrypt('r'||n||'@example.invalid',k,'cipher-algo=aes256')
 FROM generate_series(1,4) n CROSS JOIN exam_key;
INSERT INTO lib.book VALUES
 (1,'Абай жолы','М. Әуезов'),(2,'Менің атым Қожа','Б. Соқпақбаев'),
 (3,'Көшпенділер','І. Есенберлин'),(4,'Ұшқан ұя','Б. Момышұлы'),
 (5,'Ақбілек','Ж. Аймауытов'),(6,'Қан мен тер','Ә. Нұрпейісов');
INSERT INTO lib.loan(reader_id,book_id,issued) VALUES
 (1,1,'2026-11-01'),(2,2,'2026-11-20'),(3,3,'2026-12-01');
UPDATE lib.loan SET returned='2026-11-09' WHERE id=1;
COMMIT;
-- Save k privately before closing if you need to decrypt this new dataset.
SELECT * FROM lib.contacts(1,(SELECT k FROM exam_key));
