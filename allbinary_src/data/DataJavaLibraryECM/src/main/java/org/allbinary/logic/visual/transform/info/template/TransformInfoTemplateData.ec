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
// package org.allbinary.logic.visual.transform.info.template
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TransformInfoTemplateData : JObject
{
public:
   JString UNCRYPTED_EXTENSION;
   JString ENCRYPTED_EXTENSION;

   void jfields_TransformInfoTemplateData()
   {
    this.UNCRYPTED_EXTENSION = JR_lit("xsl");
    this.ENCRYPTED_EXTENSION = JR_lit("abv");
   }
   TransformInfoTemplateData jinit_TransformInfoTemplateData_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoTemplateData();
      {
      }
      return this;
   }
};

TransformInfoTemplateData TransformInfoTemplateData_instance;

void TransformInfoTemplateData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoTemplateData_instance = (TransformInfoTemplateData { }).jinit_TransformInfoTemplateData_0();
}

TransformInfoTemplateData TransformInfoTemplateData_getInstance()
{
        return (TransformInfoTemplateData_jclinit(), TransformInfoTemplateData_instance);
}


