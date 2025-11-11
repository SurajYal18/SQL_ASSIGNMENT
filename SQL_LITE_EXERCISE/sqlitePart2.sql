-- Q.1 Display Most used media types: their names and count in descending order.
select m.name as media_type,count(t.trackid) as track_count
from mediatype as m
join track as t on t.mediatypeid = m.mediatypeid
group by m.mediatypeid
order by track_count desc;

--Q.2 Provide a query showing the Invoices of customers who 
-- are from Brazil. The resultant table should show the customer's 
-- full name, Invoice ID, Date of the invoice and billing country.
select c.firstname || ' ' || c.lastname as customer_name,i.invoiceid,
i.invoicedate,i.billingcountry
from customer as c
join invoice as i on i.customerid = c.customerid
where lower(c.country) = 'brazil';

-- Q.3 Display artist name and total track count 
-- of the top 10 rock bands 
-- from dataset.
select ar.name,count(t.TrackId) as total_tracks
from artist as ar
join album as al on al.ArtistId=ar.ArtistId
join track as t on t.AlbumId=al.AlbumId
join Genre as g on g.GenreId=t.GenreId
where lower(g.name)='rock'
GROUP by ar.ArtistId
ORDER by total_tracks DESC
LIMIT 10;

-- Q.4 Display the Best customer 
--(in case of amount spent). Full name (first name and last name) 
SELECT c.firstname || ' ' || c.lastname as Full_Name,sum(i.total) as
total_spent
from Customer as c
join Invoice as i on c.CustomerId=i.CustomerId
group by c.CustomerId
ORDER by total_spent DESC
limit 1;

--Q.5 Provide a query showing Customers (just their full names,
-- customer ID and country) who are not in the US. 
SELECT CustomerId,firstname || ' ' || lastname as Full_Name,Country
from Customer  
WHERE lower(country) not in ('usa');

--Q.6 Provide a query that shows the total number of tracks in each 
-- playlist in descending order. 
-- The Playlist name should be included on the resultant table. 
select p.name as playlist_name,count(t.TrackId) as Total_track
from Playlist as p
join PlaylistTrack as pt on p.PlaylistId=pt.PlaylistId
join track as t on pt.TrackId=t.TrackId
group by p.PlaylistId
order by total_track desc;

-- Q.7 Provide a query that shows all the Tracks, but displays no IDs.
-- The result should include the Album name, Media type and Genre. 
SELECT t.name as Track_name,a.Title as Album_name,m.Name as Media_Type,
g.name as Genre_name
from Album as a
join Track as t on t.AlbumId=a.AlbumId
join MediaType as m on t.MediaTypeId=m.MediaTypeId
join Genre as g on g.GenreId=t.GenreId;

-- Q.8 Provide a query that shows the top 10 bestselling artists. 
--(In terms of earning).
select a.name,sum(iid.UnitPrice* iid.Quantity) as Earning
from Artist as a 
join Album as al on al.ArtistId=a.ArtistId
join Track as t on al.AlbumId=t.AlbumId
join InvoiceLine as iid on t.TrackId=iid.TrackId
group by a.ArtistId
order by Earning DESC
limit 10;

--Q.9 Provide a query that shows the most purchased Media Type.
select m.name as media_type,sum(il.quantity) as total_purchased
from mediatype m
join track t on t.mediatypeid = m.mediatypeid
join invoiceline il on il.trackid = t.trackid
group by m.mediatypeid
order by total_purchased desc
limit 1;

--Q.10 Provide a query that shows the purchased tracks of 2022.
-- Display Track name and Units sold. 
select t.name as Track_name,sum(il.Quantity) as units_sold
from Track t 
join InvoiceLine il on t.TrackId=il.TrackId
join Invoice i on il.InvoiceId=i.InvoiceId
where substr(i.invoicedate, 1, 4) = '2022'
group by t.TrackId
order by units_sold desc;