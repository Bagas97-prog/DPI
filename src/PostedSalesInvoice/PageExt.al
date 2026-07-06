pageextension 50201 "Posted Sales Invoice Ext IT" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("PO Insurance No.")
        {
            field("SJ FIT"; Rec."SJ FIT")
            {
                ApplicationArea = All;
            }

        }
    }
    actions
    {
        addafter("Print Debit Note")
        {
            action(UpdateSJFIT)
            {
                ApplicationArea = All;
                Caption = 'Update SJ FIT';
                Image = Edit;

                trigger OnAction()
                var
                    InputPage: Page "Sales Invoice Request Page";
                    NewRemark: Text;
                    CIPSI: Codeunit "Posted Sales Invoice CI IT";
                begin
                    if InputPage.RunModal() = Action::OK then begin
                        NewRemark := InputPage.GetRemark();
                        CIPSI.UpdateSJFIT(Rec."No.", NewRemark);
                        Message('User input: %1', NewRemark);
                    end;
                end;
            }
        }
        addafter("Print Debit Note_Promoted")
        {
            actionref(Update_SJ_FIT_Promoted; UpdateSJFIT) { }
        }
    }
}