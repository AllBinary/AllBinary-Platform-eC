/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package tags.admin
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreValidationTransformTag"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class WorkFlowsTag : StoreValidationTransformTag
{
public:
   WorkFlowsTag jinit_WorkFlowsTag_0()
   {
      jinit_StoreValidationTransformTag_0();
      {
      }
      return this;
   }
   virtual int doStartTag()
   {
      JString jtemp1;
      JString jtemp2;
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp7;
      JString jtemp8;
      JString jtemp9;
      JString jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.getCommand() != null) {
                jtemp1 = this.getCommand();
                if (jtemp1.compareTo((GLOBALS2_jclinit(), GLOBALS2_NEW)) == 0) {
                    this.setName(JR_lit("New WorkFlow View"));
                    this.setObjectFile(JR_lit("views.admin.workflow.NewView"));
                } else if (jtemp2.compareTo(this.commonStrings.INSERT) == 0) {
                    this.setName(JR_lit("Add Validation WorkFlow View"));
                    this.setObjectFile(JR_lit("views.admin.workflow.AddValidationView"));
                } else if (jtemp3.compareTo((GLOBALS2_jclinit(), GLOBALS2_VIEW)) == 0) {
                    this.setName(JR_lit("Validation WorkFlow View"));
                    this.setObjectFile(JR_lit("views.admin.workflow.WorkflowsValidationView"));
                } else if (jtemp4.compareTo((GLOBALS2_jclinit(), GLOBALS2_EDIT)) == 0) {
                    this.setName(JR_lit("Validation WorkFlow View"));
                    this.setObjectFile(JR_lit("views.admin.workflow.EditValidationView"));
                } else if (jtemp5.compareTo(this.commonStrings.UPDATE) == 0) {
                    this.setName(JR_lit("Update Validation WorkFlow View"));
                    this.setObjectFile(JR_lit("views.admin.workflow.UpdateValidationView"));
                } else if (jtemp6.compareTo(this.commonStrings.DELETE) == 0) {
                    this.setName(JR_lit("Delete Validation WorkFlow View"));
                    this.setObjectFile(JR_lit("views.admin.workflow.DeleteValidationView"));
                } else if (jtemp7.compareTo((GLOBALS2_jclinit(), GLOBALS2_BACKUP)) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else if (jtemp8.compareTo((GLOBALS2_jclinit(), GLOBALS2_RESTORE)) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else if (jtemp9.compareTo(this.commonStrings.DROP) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else if (jtemp10.compareTo(this.commonStrings.CREATE) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such View Command: ")), JR_ofObject(this.getCommand()))));
                }
                { int jreturnValue = StoreValidationTransformTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Command Null")));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_SKIP_BODY);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void WorkFlowsTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


