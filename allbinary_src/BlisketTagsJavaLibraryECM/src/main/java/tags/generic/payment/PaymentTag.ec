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
// package tags.generic.payment
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreValidationTransformTag"
import "PaymentData"
import "AbResponseHandler"
import "LicensingException"
import "JspTagException"

public class PaymentTag : StoreValidationTransformTag
{
public:
   PaymentTag jinit_PaymentTag_0()
   {
      jinit_StoreValidationTransformTag_0();
      {
      }
      return this;
   }
   virtual int doStartTag()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.setName(JR_lit("Basic Payment View"));
            this.setObjectFile(JR_lit("views.generic.payment.ValidationView"));
            if (this.getCommand() != null) {
                
                
                
                if (this.getCommand().compareTo((PaymentData_jclinit(), PaymentData_VIEW)) == 0 || this.getCommand().compareTo((PaymentData_jclinit(), PaymentData_CHANGE)) == 0 || this.getCommand().compareTo((PaymentData_jclinit(), PaymentData_ADDNEW)) == 0) {
                } else if (this.getCommand().compareTo(this.commonStrings.INSERT) == 0) {
                } else if (this.getCommand().compareTo(this.commonStrings.DELETE) == 0) {
                    { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry1); return jreturnValue; }
                } else if (this.getCommand().compareTo((PaymentData_jclinit(), PaymentData_SELECT)) == 0) {
                    { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry1); return jreturnValue; }
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such View Command: ")), JR_ofObject(this.getCommand()))));
                }
                { int jreturnValue = StoreValidationTransformTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Command Null")));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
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


void PaymentTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


