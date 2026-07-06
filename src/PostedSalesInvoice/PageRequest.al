page 50202 "Sales Invoice Request Page"
{
    PageType = StandardDialog;
    ApplicationArea = All;
    Editable = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("SJ FIT"; SJFIT)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        SJFIT: Text[200];

    procedure GetRemark(): Text
    begin
        exit(SJFIT);
    end;
}
