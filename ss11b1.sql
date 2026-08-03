create database s11b1;
use s11b1;
create table Products(
`productID` int primary key ,
`productName` varchar(100) not null,
`quantity` int not null
);
create table InventoryChanges (
`changeID` int primary key ,
`productID` int not null,
`oldQuantity` int not null,
`newQuantity` int not null,
`changeDate` datetime not null default current_timestamp,
constraint FK_InventoryChanges_Products
foreign key (productID)
references Products(productID)
);
DELIMITER //
create trigger afterproductupgrade 
after update on Products for each row
begin
    insert into InventoryChanges
        (productID, oldQuantity, newQuantity, changeDate)
    select
        d.productID,
        d.quantity,
        i.quantity,
		getdate()
    from deleted d
	join inserted i
        on d.productID = i.productID
    where d.quantity <> i.quantity;
end //
DELIMITER ;
