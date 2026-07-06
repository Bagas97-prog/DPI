pageextension 50203 "Customer List Ext" extends "Customer List"
{
    layout
    {
        addafter(Name)
        {
            field("Parent Customer Name"; Rec."Parent Customer Name")
            {
                ApplicationArea = All;
            }
        }
    }
}