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
// package views.compound
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "LogUtil"
import "TransformInfoInterface"
import "XmlDocumentHelper"
import "CompoundTransform"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class CompoundComponentView : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   void jfields_CompoundComponentView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CompoundComponentView jinit_CompoundComponentView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_CompoundComponentView();
      }
      return this;
   }
   virtual JString view()
   {
      CompoundTransform jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JString result;
            success = XmlDocumentHelper_toString1(this.getDoc());
            jtemp1 = (CompoundTransform { }).jinit_CompoundTransform_1(this.getTransformInfoInterface());
            result = jtemp1.translate(success);
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void CompoundComponentView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


