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
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class DateRangeOrderHistoryTag : StoreValidationTransformTag
{
public:
   LogUtil logUtil;
   JString status;

   void jfields_DateRangeOrderHistoryTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DateRangeOrderHistoryTag jinit_DateRangeOrderHistoryTag_0()
   {
      {
        jinit_StoreValidationTransformTag_0();
        jfields_DateRangeOrderHistoryTag();
      }
      return this;
   }
   virtual void setStatus(JString value)
   {
        this.status = value;
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp1;
      JString jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
                this.logUtil.putF(JR_lit("Tag Start"), this, this.tagStrings.DO_START_TAG);
            }
            this.setName(JR_lit("Range Order History View"));
            this.setObjectFile(JR_lit("views.admin.orderhistory.DateRangeOrderHistoryView"));
            if (this.getCommand() != null) {
                jtemp2 = this.getCommand();
                if (jtemp2.compareTo((GLOBALS2_jclinit(), GLOBALS2_VIEW)) == 0) {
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


void DateRangeOrderHistoryTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


