pageextension 50202 "Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter("Document No.")
        {
            field(SOStatus; GetSOStatus(Rec))
            {
                ApplicationArea = All;
                Caption = 'SO Status';
            }
            field("Blanket Order No."; Rec."Blanket Order No.")
            {
                ApplicationArea = All;
            }
            field(ParentCustomerCode; Rec.ParentCustomerCode)
            {
                ApplicationArea = All;
            }
            field(ParentCustomerName; Rec.ParentCustomerName)
            {
                ApplicationArea = All;
            }
            field("External Document No."; Rec."External Document No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(Quantity)
        {
            field("Quantity BSO"; Rec."Quantity BSO")
            {
                ApplicationArea = All;
            }
        }
    }
    procedure GetSOStatus(SOLine: Record "Sales Line") Status: Enum "Sales Document Status"
    var
        SO: Record "Sales Header";
    begin
        SO.Get(SOLine."Document Type", SOLine."Document No.");
        exit(SO.Status);
    end;
}