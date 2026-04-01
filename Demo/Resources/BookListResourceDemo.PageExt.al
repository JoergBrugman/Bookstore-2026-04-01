namespace GetUse.Academy.Bookstore.Demo.Resources;
using GetUse.Academy.Bookstore;

pageextension 50103 "Book List Resource Demo" extends "Book List"
{
    actions
    {
        addlast(Demo)
        {
            action(ResourceListDemo)
            {
                Caption = 'List Resources';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the List Resources action.';
                trigger OnAction()
                var
                    ResourceList: List of [Text];
                    Txt: Text;
                    TxtBuilder: TextBuilder;
                begin
                    ResourceList := NavApp.ListResources();
                    foreach Txt in ResourceList do
                        TxtBuilder.AppendLine(Txt);
                    Message(TxtBuilder.ToText());
                end;
            }
            action(ResourceReadCSV)
            {
                Caption = 'Read CSV';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the Read CSV action.';
                trigger OnAction()
                var
                    InStr: InStream;
                    ValueText: Text;
                    TxtBuilder: TextBuilder;
                begin
                    NavApp.GetResource('ProgrammingLanguages.csv', InStr);
                    while not InStr.EOS do begin
                        InStr.ReadText(ValueText);
                        TxtBuilder.AppendLine(ValueText);
                    end;
                    Message(TxtBuilder.ToText());
                end;
            }
        }
    }
}