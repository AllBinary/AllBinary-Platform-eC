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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AbFileInputStream"
import "InputStream"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbFile"
import "AbFileLocalInputStream"

public class CloudStreamUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_CloudStreamUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   CloudStreamUtil jinit_CloudStreamUtil_0()
   {
      jinit_JObject_0();
      jfields_CloudStreamUtil();
      return this;
   }
   virtual InputStream getFile(AbFile file)
   {
      LogConfigTypeFactory jtemp1;
        InputStream inputStream;
        int available;
        inputStream = AbFileInputStream_createFromAbFile(file);
        available = inputStream.available();
        if (available > 0) {
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Cloud File Bytes: ")), JR_ofInt(available)), this, JR_lit("processRequest()"));
            }
        }
        return inputStream;
   }
   virtual InputStream getFileAnyWhere(AbFile file)
   {
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        InputStream inputStream;
        int available;
        inputStream = (AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file);
        available = inputStream.available();
        if (available > 0) {
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Local File Bytes: ")), JR_ofInt(available)), this, JR_lit("processRequest()"));
            }
        } else {
            inputStream = AbFileInputStream_createFromAbFile(file);
            available = inputStream.available();
            if (available > 0) {
                jtemp2 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEWERROR)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Cloud File Bytes: ")), JR_ofInt(available)), this, JR_lit("processRequest()"));
                }
            }
        }
        return inputStream;
   }
   virtual InputStream getFileLocal(AbFile file)
   {
      LogConfigTypeFactory jtemp4;
        InputStream inputStream;
        int available;
        inputStream = (AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file);
        available = inputStream.available();
        if (available > 0) {
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Local File Bytes: ")), JR_ofInt(available)), this, JR_lit("processRequest()"));
            }
        }
        return inputStream;
   }
};

CloudStreamUtil CloudStreamUtil_instance;

void CloudStreamUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CloudStreamUtil_instance = (CloudStreamUtil { }).jinit_CloudStreamUtil_0();
}

CloudStreamUtil CloudStreamUtil_getInstance()
{
        return (CloudStreamUtil_jclinit(), CloudStreamUtil_instance);
}


