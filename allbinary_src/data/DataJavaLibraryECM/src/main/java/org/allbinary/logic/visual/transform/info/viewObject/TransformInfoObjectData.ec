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
// package org.allbinary.logic.visual.transform.info.viewObject
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TransformInfoObjectData : JObject
{
public:
   JString UNCRYPTED_EXTENSION;
   JString ENCRYPTED_EXTENSION;

   void jfields_TransformInfoObjectData()
   {
    this.UNCRYPTED_EXTENSION = JR_lit("class");
    this.ENCRYPTED_EXTENSION = JR_lit("abw");
   }
   TransformInfoObjectData jinit_TransformInfoObjectData_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoObjectData();
      {
      }
      return this;
   }
};

TransformInfoObjectData TransformInfoObjectData_instance;

void TransformInfoObjectData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoObjectData_instance = (TransformInfoObjectData { }).jinit_TransformInfoObjectData_0();
}

TransformInfoObjectData TransformInfoObjectData_getInstance()
{
        return (TransformInfoObjectData_jclinit(), TransformInfoObjectData_instance);
}


