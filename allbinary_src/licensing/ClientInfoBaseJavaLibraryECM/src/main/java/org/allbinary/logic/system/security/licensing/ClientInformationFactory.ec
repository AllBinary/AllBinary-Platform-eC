/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "CommonStrings"
import "StringUtil"
import "ClientInformation"

public class ClientInformationFactory : JObject
{
public:

   ClientInformationFactory jinit_ClientInformationFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ClientInformation getInstance()
   {
        LogUtil logUtil;
        CommonStrings commonStrings;
        StringUtil stringUtil;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        logUtil.putF(commonStrings.NOT_IMPLEMENTED, this, commonStrings.GET_INSTANCE);
        stringUtil = StringUtil_getInstance();
        return (ClientInformation { }).jinit_ClientInformation_4(stringUtil.NULL_STRING, stringUtil.NULL_STRING, stringUtil.NULL_STRING, stringUtil.NULL_STRING);
   }
};


void ClientInformationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


