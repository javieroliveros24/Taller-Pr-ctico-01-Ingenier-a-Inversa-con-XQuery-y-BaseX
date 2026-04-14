//RETO 1
for $libro in
collection("biblioteca")//libro
where $libro/@categoria = "programacion" and number($libro/precio) > 30
order by $libro/titulo descending
return
<resultado>Titulo: {data($libro/titulo)}- Precio: {data($libro/precio)}€</resultado> 

//RETO 2
for $libro in /biblioteca/libro
let $nombre_autor := $libro/autor
group by $nombre_autor
where count($libro) > 1
return 
<resultado>{$nombre_autor} - Total: {count($libro)} Libros</resultado>