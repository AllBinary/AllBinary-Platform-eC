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
// package tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ValidationTransformTag"
import "LogUtil"
import "StoreFrontData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbResponseHandler"
import "JspTagException"

public class StoreValidationTransformTag : ValidationTransformTag
{
public:
   LogUtil logUtil;
   JString storeName;

   void jfields_StoreValidationTransformTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreValidationTransformTag jinit_StoreValidationTransformTag_0()
   {
      {
        jinit_ValidationTransformTag_0();
        jfields_StoreValidationTransformTag();
      }
      return this;
   }
   virtual void setStoreName(JString value)
   {
      HashMap jtemp1;
      StoreFrontData jtemp2;
        this.storeName = value;
        jtemp2 = StoreFrontData_getInstance();
        jtemp1 = this.getPropertiesHashMap();
        jtemp1.put(jtemp2.NAME, this.storeName);
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.JSPTAG)) {
                this.logUtil.putF(JR_lit("Tag Start"), this, this.tagStrings.DO_START_TAG);
            }
            { int jreturnValue = ValidationTransformTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (ValidationTransformTag_jclinit(), ValidationTransformTag_SKIP_BODY);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void StoreValidationTransformTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


