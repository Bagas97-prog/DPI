pageextension 50204 "General Ledger Entries Ext" extends "General Ledger Entries"
{
    layout
    {
        addafter("Posting Date")
        {
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
            }
        }
    }
}