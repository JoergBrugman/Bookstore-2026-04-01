namespace GetUse.Academy.Bookstore.Demo.RecordID;
using GetUse.Academy.Bookstore;

pageextension 50104 "Book List RecordID" extends "Book List"
{
    actions
    {
        addlast(Demo)
        {
            action(RecordIDNamespace)
            {
                Caption = 'RecordID with Namespace';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the RecordID with Namespace action.';
                trigger OnAction()
                begin
                    Message(Format(Rec.RecordId, 0, 0));
                    Message(Format(Rec.RecordId, 0, 2));
                    Message(Format(Rec.RecordId, 0, 9));
                end;
            }
        }
    }

}