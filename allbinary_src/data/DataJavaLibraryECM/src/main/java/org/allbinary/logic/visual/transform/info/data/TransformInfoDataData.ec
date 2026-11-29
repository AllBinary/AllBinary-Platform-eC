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
// package org.allbinary.logic.visual.transform.info.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonDataFileStrings"

public class TransformInfoDataData : JObject
{
public:
   JString UNCRYPTED_EXTENSION;
   JString ENCRYPTED_EXTENSION;

   void jfields_TransformInfoDataData()
   {
      CommonDataFileStrings jtemp1;
      CommonDataFileStrings jtemp2;
    jtemp1 = CommonDataFileStrings_getInstance();
    this.UNCRYPTED_EXTENSION = jtemp1.UNCRYPTED_EXTENSION;
    jtemp2 = CommonDataFileStrings_getInstance();
    this.ENCRYPTED_EXTENSION = jtemp2.ENCRYPTED_EXTENSION;
   }
   TransformInfoDataData jinit_TransformInfoDataData_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoDataData();
      {
      }
      return this;
   }
};

TransformInfoDataData TransformInfoDataData_instance;

void TransformInfoDataData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoDataData_instance = (TransformInfoDataData { }).jinit_TransformInfoDataData_0();
}

TransformInfoDataData TransformInfoDataData_getInstance()
{
        return (TransformInfoDataData_jclinit(), TransformInfoDataData_instance);
}


