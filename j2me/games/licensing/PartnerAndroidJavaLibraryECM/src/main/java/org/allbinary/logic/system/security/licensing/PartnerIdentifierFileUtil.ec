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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ResourceUtil"
import "InputStream"
import "InputStreamReader"
import "StringUtil"
import "CommonStrings"

public class PartnerIdentifierFileUtil : JObject
{
public:
   LogUtil logUtil;
   JString FILE_NAME;

   void jfields_PartnerIdentifierFileUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.FILE_NAME = JR_lit("partner.txt");
   }

   PartnerIdentifierFileUtil jinit_PartnerIdentifierFileUtil_0()
   {
      jinit_JObject_0();
      jfields_PartnerIdentifierFileUtil();
      return this;
   }
   virtual JString get_()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ResourceUtil resourceUtil;
            InputStream inputStream;
            InputStreamReader inputStreamReader;
            uint16 * chars;
            int size;
            JString partnerString;
            resourceUtil = ResourceUtil_getInstance();
            inputStream = resourceUtil.getResourceAsStream(this.FILE_NAME);
            inputStreamReader = (InputStreamReader { }).jinit_InputStreamReader_1(inputStream);
            chars = ((uint16 *) JR_newArray(sizeof(uint16), 30));
            size = inputStreamReader.read_1((void *)(chars));
            jtemp1 = StringUtil_getInstance();
            partnerString = jtemp1.EMPTY_STRING;
            if (size > 0) {
                partnerString = JString_fromChars((void *)(chars), 0, size);
            }
            inputStreamReader.close();
            { JString jreturnValue = partnerString; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            jtemp2 = StringUtil_getInstance();
            return jtemp2.NULL_STRING;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

PartnerIdentifierFileUtil PartnerIdentifierFileUtil_instance;

void PartnerIdentifierFileUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PartnerIdentifierFileUtil_instance = (PartnerIdentifierFileUtil { }).jinit_PartnerIdentifierFileUtil_0();
}

PartnerIdentifierFileUtil PartnerIdentifierFileUtil_getInstance()
{
        return (PartnerIdentifierFileUtil_jclinit(), PartnerIdentifierFileUtil_instance);
}


