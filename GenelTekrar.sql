--Create table tblzz(


--Id int unique,
--rerasra
--)
-- EKLEME İŞLEMİ
--Alter table TBLDersler
--add Kontenjan smallint

-- SİLME İŞLEMİ
--Alter table TBLDersler
--drop column kontenjan 

--select * from Tbl_Ogrenciler where OGRSEHİR='Istanbul'

--UPDATE  Tbl_Notlar set Ortalama=   (Sınav1+Sınav2+Sınav3)/3 from Tbl_Notlar


--UPDATE  Tbl_Notlar set Durum='True' where Ortalama>=50 

--insert into Tbl_Ogrenciler(OGRAD,OGRCINSIYET,OGRKULUP,OGRSEHİR,OGRSOYAD) values('Mahmut','Erkek','Satranç','Bolu','karaşimşek')

--insert into Tbl_Notlar (OGRID,DersId,Sınav1,Sınav2,Sınav3,Ortalama,Durum) values(7,1,55,66,77,66,1)

--delete from TBLDersler where xxxx

-- truncate table tbldersler  -> Tablodaki tüm satırları tek seferde siler (filtre yok).
--select Count(Ortalama) from Tbl_Notlar 
--select Avg(Ortalama) from Tbl_Notlar 
--select Max(Ortalama) from Tbl_Notlar 
--select Min(Ortalama) from Tbl_Notlar 
--select Sum(Ortalama) from Tbl_Notlar 
--select Count(Ortalama)as 'sayi' from Tbl_Notlar 

--select Sum(Sınav1),Sum(Sınav2),Sum(Sınav3) from Tbl_Notlar

--select Count(*),OGRKULUP from Tbl_Ogrenciler group by OGRKULUP 
--select Count(*),OGRCINSIYET from Tbl_Ogrenciler group by OGRCINSIYET 

--SELECT COUNT(*), Durum, DersId FROM Tbl_Notlar GROUP BY Durum, DersId;

--select Count(*),OGRKULUP from Tbl_Ogrenciler group by Count(*) 
--GROUP BY sadece kolon adları veya bunlardan türetilmiş ifadeler ile yapılabilir.


--select Count(*),OGRKULUP from Tbl_Ogrenciler group by OGRKULUP  having count(*)=1
-- count 1 olanları getirir.

--select Count(*),Durum as 'Geçenler' from Tbl_Notlar group by Durum having Durum=1
--select Count(*),Durum as 'Kalanlar' from Tbl_Notlar group by Durum having Durum=0
--HAVİ,NG BURADA ÇOK İŞE YARAR SADECE GROUP BY İLE KULLANILIR.
--Group by anlamlı olmalı having de ona göre gelsin.

--select * from Tbl_Ogrenciler where OGRAD like '%a%' or OGRSOYAD like '%a%'
--select * from Tbl_Ogrenciler where OGRAD like '%a%' and OGRSOYAD like '%a%'
--select * from Tbl_Ogrenciler where OGRAD like '%a%' and OGRSOYAD not like '%a%'
--BURADA LİKE VE NOT LİKE KOMUTLARI DİKKAT ETÖMEK GEREK

--select distinct OGRCINSIYET from Tbl_Ogrenciler
--select distinct OGRSEHİR from Tbl_Ogrenciler

--select Ortalama from Tbl_Notlar order by Ortalama asc a-z
--select * from Tbl_Notlar where OGRID>5  order by Ortalama desc    z-a

--%an_% => an ile biteni getirmez _ devamı var anlamı verir.
--'[A-M]%' => SADECE A HARFİ İLE M HARFİ ARASINDA BAŞLAYANLARI GETİR
--'[A,B]%' => A YA DA B İLE BAŞLAYAN
--'%[A,B]%' => A YA DA B İÇEREN
--'%[A,B]' => A YA DA B İLE BİTEN


--Select TOP 3 * from Tbl_Ogrenciler      --  id<3 desem belki idler silinmiş olucak.
--select top 3 * from Tbl_Ogrenciler order by OGRID desc  aşağıdan 3 kişi sıralama ters.
--select top 5 * from Tbl_Notlar order by Sınav1 desc
--Select TOP x percent from aa order by asc => ilk x satırı getirir  
--percent yüzde demek yüzde xlik kısmını getir tablonun
--select top 40 percent * from Tbl_Ogrenciler

--select * from Tbl_Ogrenciler where OGRSEHİR='Istanbul' or OGRSEHİR='Eskisehir' or OGRSEHİR='İzmir'
--select * from Tbl_Ogrenciler where OGRSEHİR in('Istanbul','İzmir','Eskisehir')
--select * from Tbl_Notlar where Ortalama=50.00 or Ortalama =65.00
--select * from Tbl_Notlar where Ortalama not in(50.00,65.00) 
--İÇERMİYOR NOT IN YAPTIKK
--İN ile kısaltıyoruz


 
--select * from Tbl_Notlar where Ortalama between 75 and 100 ORDER BY Ortalama desc
--BETWEEN X AND Y      X VE Y ARASINDA 
--not between de var 


--birebir bire çok çoka çok ilişki 
-- Login açık bağlantıları sonlandır

--PRİMARY KEY NEDİR?
--Benzersizdir → Aynı değeri iki satırda olamaz.
--Null olamaz → Boş bırakmak mümkün değildir.
--Tek veya birden fazla sütundan oluşabilir → Buna composite primary key denir.
--İLİŞKİ OLUNCA YENİ DEĞER EKLEYİNCE İLİŞKİ KURAMAZSA HATA VERİR ÖRNEK 5 NO GRUP YOKSA 5 YAZARSAK ÖĞRENCİ TABLOSYNA HATA VERİR


--select DersAdi,Ortalama  from Tbl_Notlar  
--inner join Tbl_Dersler
--on Tbl_Notlar.DersId=Tbl_Dersler.DersId

--  select DersAdi,Ortalama,Sınav1,Sınav2,Sınav3,OGRAD from Tbl_Notlar  
--  inner join Tbl_Dersler
--  on Tbl_Notlar.DersId=Tbl_Dersler.DersId
--  inner join Tbl_Ogrenciler
--  on Tbl_Notlar.OGRID=Tbl_Ogrenciler.OGRID

 -- select DersAdi,Ortalama,Sınav1,Sınav2,Sınav3,OGRAD,DurumName from Tbl_Notlar  
 --inner join Tbl_Dersler
 --on Tbl_Notlar.DersId=Tbl_Dersler.DersId
 --inner join Tbl_Ogrenciler
 --on Tbl_Notlar.OGRID=Tbl_Ogrenciler.OGRID
 --inner join Tbl_Durum
 --on Tbl_Notlar.Durum=Tbl_Durum.DurumId


--SELECT  DersAdi, AVG(Ortalama) AS Ortalama
--FROM Tbl_Notlar 
--INNER JOIN Tbl_Dersler  ON Tbl_Notlar.DersId = Tbl_Dersler.DersId
--GROUP BY Tbl_Dersler.DersAdi


--Sub Query
--select * from Tbl_Notlar where DersId=(  select DersId from Tbl_Dersler where DersAdi='Matematik')

--algoritma dersinde en yüksek sınav 1i getir

--select DersAdi,MAX(Sınav1) from Tbl_Notlar
--inner join Tbl_Dersler
--on Tbl_Dersler.DersId=Tbl_Notlar.DersId
--group by Tbl_Dersler.DersAdi order by Max(Sınav1) asc

--insert into Tbl_Ogrenciler(OGRAD,OGRCINSIYET,OGRKULUP,OGRSEHİR,OGRSOYAD) values('Ahmet','Erkek','3','İstanbul','Çakar') 
--burada tırnaklı yazdım stringi otomatik dönüştürdü ama yapma dikkatli ol !!

--select * from Tbl_Notlar 
--right join Tbl_Ogrenciler
--on Tbl_Notlar.OGRID=Tbl_Ogrenciler.OGRID

-- select * from Tbl_Ogrenciler 
--full join Tbl_Group
--on Tbl_Group.GroupId=Tbl_Ogrenciler.OGRKULUP


-- **********************************************************************************************
--select 20-4 as'Çıkarma' ,20+4 as 'toplam'
--update Tbl_Notlar set Sınav1=Sınav1+5 where Sınav1<=95
--update Tbl_Notlar set Ortalama=(Sınav1+Sınav2+Sınav3)/3
--select * from 
--(select DersAdi, avg(ortalama) as'MaxOrt' from Tbl_Notlar
--inner join Tbl_Dersler o
--on o.DersId=Tbl_Notlar.DersId
--group by DersAdi
--)as t
--order by t.MaxOrt asc
--************************************************************************************************



--Alter table Tbl_Notlar
--add Durum2 varchar(10)
--update Tbl_Notlar set Durum2='Üstünde' where Durum=1
--update Tbl_Notlar set Durum2='Kaldı' where Durum=0
--select * from Tbl_Notlar


--INNER JOİNİ KENDİ SELECT İLE ÇEKTİĞİMİZ TABLOYU DA VEREBİLİYORMUŞUZ....

--UPDATE n
--SET n.Durum2 = 
--    CASE 
--        WHEN n.Ortalama < x.DersOrt THEN 'altında'
--        ELSE 'üstünde'
--    END
--FROM Tbl_Notlar n
--INNER JOIN (
--   SELECT DersId, AVG(Ortalama) AS DersOrt
 --   FROM Tbl_Notlar
 --   GROUP BY DersId
--) x ON n.DersId = x.DersId;

--ABS => MUTLAK DEĞER
--select ABS(-85) AS'A'

--POWER => KUVVET ALMA
--SELECT POWER(4,7) 

--SQRT => KAREKÖK
--SELECT SQRT(3)

--FLOOR => TABANA YUVARLAR  ,CEİLİNG=> TAVANA YUVARLAR
 
--SELECT FLOOR(9.9999999999999999)as 'Taban Floor',CEILING(9.0000001)  as 'Tavan Ceiling'
--NOT!!!!!!!!!!!!!!!!   => AS zorunlu değil, sadece okunabilirlik ve standart için tercih edilir.


--UPPER LOWER 
--SELECT UPPER(OGRAD) from Tbl_Ogrenciler

--select UPPER(OGRAD),LOWER(OGRSOYAD) OGRSEHİR,GroupName from Tbl_Ogrenciler o
--inner join Tbl_Group g
--on g.GroupId=o.OGRKULUP
--where GroupName='Kitaplık' and OGRSEHİR='İstanbul'
--order by OGRSEHİR,GroupName


--SUBSTRING (HANGİ STRİNG,KAÇTAN BAŞLA, KAÇ KARAKTER AL 
--select SUBSTRING(OGRSEHİR,3,4)as'1bes' ,lower(OGRAD) as'kücült',upper(OGRSOYAD)as 'büyült' from Tbl_Ogrenciler

--select SUBSTRING(GroupName,1,3)as'1bes' ,lower(OGRAD) as'kücült',upper(OGRSOYAD)as 'büyült' from Tbl_Ogrenciler
--inner join Tbl_Group
--on Tbl_Group.GroupId=Tbl_Ogrenciler.OGRID

--left ve right sol ve sağdan kaç karektetr alıcağımızı gösterir.
--select LEFT('Mahmut Tuncer',8 )
--select right('Mahmut Tuncer',8 )

--select len(OGRAD) From Tbl_Ogrenciler  
--Len kullandığımızda avg,max,min,sum gibi işlemiyor yani  Group by kullanmdan select yapabilirz. 

--    LTRIM , RTRIM  , REPLACE  =>  sOLDAKİ BOŞLUKLARI KALDIRIR,SAĞDAKİ BOŞLUKLARI KALDIRIR



--Select REPLACE('Recep Çakar Kastamonu Cide','a','e')   --=>  a  harfi e harfi olarak değişti.

--select CHARINDEX('a','MEHMET TANRIVERDİ ali',2) => 2. indexten sonra aramaya başlar.
--select CHARINDEX('R',ograd) from Tbl_Ogrenciler  -- kaçıncı indexte olduğu söyledi

--select reverse(Ograd) from Tbl_Ogrenciler  => reverse stringi ters çevirir.


--BİR TABLO 1 TANE PRİMARY KEY VARDIR 1DEN FAZLA UNİQUE VARDIR.
--Özellik	      PRIMARY KEY				   UNIQUE
--Benzersiz		  Evet						   Evet
--NULL değer	  Hayır						   Evet
--                Tablo başına	1 tane	       Birden fazla olabilir
--                Amaç	Ana kimlik	           T ekrarsızlık kontrolü


--create procedure spMusteriGetir
--as 
--begin 
--select * from Tbl_Dersler
--end
--exec spMusteriGetir


--create proc sp_DersEkle
--@DersAdi varchar(50)
--as
--begin
--insert into Tbl_Dersler(DersAdi) values(@DersAdi)
--end

--exec sp_DersEkle @DersAdi='Elektrik'

--exec spMusteriGetir

--create proc sp_UpdateDers
--@id int,
--@DersAdi varchar(50)
--as
--begin
--update Tbl_Dersler set DersAdi=@DersAdi where DersId=@id
--end

--exec sp_UpdateDers @DersAdi='Web Programlama',@id=5

--create proc sp_DeleteDers
--@id int
--as
--begin
--delete from Tbl_Dersler where DersId=@id
--end

--exec sp_DeleteDers @id=5

--  exec sp_DeleteDers @id=(select top 1  DersId from Tbl_Dersler where DersId>4)  => exec içinde sabit değer ya da değişken olmalı böyle çalışmıyor çalışmazz!!!



--alter table Tbl_Notlar
--add constraint c_ortalama check(Ortalama<=100 )


--alter table Tbl_Notlar
--drop constraint  c_ortalama

--sp_help 'Tbl_Notlar'


--KISITLAYICILARI TABLO OLUŞTURURKEN EKLERİZ GYA DA ALTER TABLE ADD CONSTARİN DİYEREK EKLERİZZ

--alter table Tbl_Durum
--add constraint d_Durum default 1 for DurumId;
--

--create trigger TriggerNot
--on Tbl_Notlar 
--after delete
--as
--begin 
--select 'silindi'
--end

--delete Tbl_Notlar where NOTID=29


--declare @değiskenismi veritipi