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
// package org.allbinary.logic.visual.transform.template.customizer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TransformTemplateCustomizerData : JObject
{
public:
   TransformTemplateCustomizerData jinit_TransformTemplateCustomizerData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString TransformTemplateCustomizerData_NAME;

void TransformTemplateCustomizerData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformTemplateCustomizerData_NAME = JR_lit("TEMPLATE_CUSTOMIZER_NAME");
}


