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
// package org.allbinary.logic.visual.transform.info.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonDataFileStrings"

public class TransformInfoObjectConfigData : JObject
{
public:
   JString NAME;
   JString VARKEY;
   JString UNCRYPTED_EXTENSION;
   JString ENCRYPTED_EXTENSION;

   void jfields_TransformInfoObjectConfigData()
   {
      CommonDataFileStrings jtemp1;
      CommonDataFileStrings jtemp2;
    this.NAME = JR_lit("OBJECTCONFIG_NAME");
    this.VARKEY = JR_lit("$");
    jtemp1 = CommonDataFileStrings_getInstance();
    this.UNCRYPTED_EXTENSION = jtemp1.UNCRYPTED_EXTENSION;
    jtemp2 = CommonDataFileStrings_getInstance();
    this.ENCRYPTED_EXTENSION = jtemp2.ENCRYPTED_EXTENSION;
   }
   TransformInfoObjectConfigData jinit_TransformInfoObjectConfigData_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoObjectConfigData();
      {
      }
      return this;
   }
};

TransformInfoObjectConfigData TransformInfoObjectConfigData_instance;

void TransformInfoObjectConfigData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoObjectConfigData_instance = (TransformInfoObjectConfigData { }).jinit_TransformInfoObjectConfigData_0();
}

TransformInfoObjectConfigData TransformInfoObjectConfigData_getInstance()
{
        return (TransformInfoObjectConfigData_jclinit(), TransformInfoObjectConfigData_instance);
}


