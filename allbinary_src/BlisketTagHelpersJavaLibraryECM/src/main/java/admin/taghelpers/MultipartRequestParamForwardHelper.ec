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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "PageContext"
import "RequestMapInterface"
import "BasicArrayList"
import "InventoryItemViewParentTagHelper"
import "HelperTag"
import "StringMaker"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonSeps"
import "HashMap"
import "GLOBALS2"
import "StringValidationUtil"

public class MultipartRequestParamForwardHelper : JObject
{
public:
   LogUtil logUtil;
   PageContext pageContext;
   JObject requestMapInterface;
   JString page;
   JString command;
   BasicArrayList paramVector;

   void jfields_MultipartRequestParamForwardHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MultipartRequestParamForwardHelper jinit_MultipartRequestParamForwardHelper_5(HelperTag parentHelperTag, JString page, JString command, BasicArrayList paramVector, PageContext pageContext)
   {
      InventoryItemViewParentTagHelper jtemp1;
      jinit_JObject_0();
      jfields_MultipartRequestParamForwardHelper();
      {
        this.pageContext = pageContext;
        this.page = page;
        this.command = command;
        this.paramVector = paramVector;
        jtemp1 = InventoryItemViewParentTagHelper_getInstance();
        this.requestMapInterface = jtemp1.getRequestMapInterface(parentHelperTag);
      }
      return this;
   }
   virtual void forward()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.shouldForward()) {
                JString params;
                StringMaker stringBuffer;
                params = this.getParams();
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(this.page);
                stringBuffer.append(params);
                this.pageContext.forward(stringBuffer.toString());
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("forward()"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   JString getParams()
   {
        CommonSeps commonSeps;
        JString AMP;
        JString QUESTION;
        JString EQUALS;
        HashMap hashMap;
        StringMaker stringBuffer;
        int size;
        commonSeps = CommonSeps_getInstance();
        AMP = commonSeps.AMPERSAND;
        QUESTION = commonSeps.QUESTION;
        EQUALS = commonSeps.EQUALS;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.requestMapInterface, "getRequestHashMap"))(this.requestMapInterface));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        size = this.paramVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString key;
            JString value;
            key = ((JString)(this.paramVector.get_(index)));
            value = ((JString)(hashMap.get_(key)));
            if (index != 0) {
                stringBuffer.append(AMP);
            } else {
                stringBuffer.append(QUESTION);
            }
            stringBuffer.append(key);
            stringBuffer.append(EQUALS);
            stringBuffer.append(value);
        } }
        return stringBuffer.toString();
   }
   bool shouldForward()
   {
      StringValidationUtil jtemp3;
      StringValidationUtil jtemp4;
        HashMap hashMap;
        JString requestCommand;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.requestMapInterface, "getRequestHashMap"))(this.requestMapInterface));
        requestCommand = ((JString)(hashMap.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
        jtemp4 = StringValidationUtil_getInstance();
        jtemp3 = StringValidationUtil_getInstance();
        if (jtemp3.isEmpty(this.command) || (!jtemp4.isEmpty(requestCommand) && this.command.compareTo(requestCommand) == 0)) {
            return true;
        }
        return false;
   }
};


void MultipartRequestParamForwardHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


