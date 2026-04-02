namespace GetUse.Academy.Bookstore.Interface;

codeunit 50105 "Book Type Paperback Impl." implements "Book Type Process V2"
{
    procedure StartDeployBook()
    begin
        Message('Print on Demand');
    end;

    procedure StartDeliverBook()
    begin
        Message('Mit DPD STANDARD versenden');
    end;

    procedure CheckQuality()
    begin
        Message('Qualitätsprüfung durchgeführt');
    end;
}