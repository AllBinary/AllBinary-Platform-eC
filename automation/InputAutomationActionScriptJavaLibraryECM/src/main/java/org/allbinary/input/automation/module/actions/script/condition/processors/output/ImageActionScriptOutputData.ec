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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ImageActionScriptOutputData : JObject
{
public:
   ImageActionScriptOutputData jinit_ImageActionScriptOutputData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString ImageActionScriptOutputData_NAME;
JString ImageActionScriptOutputData_SAVE;
JString ImageActionScriptOutputData_DISPLAY;
JString ImageActionScriptOutputData_TYPE;
JString ImageActionScriptOutputData_TYPES;

void ImageActionScriptOutputData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageActionScriptOutputData_NAME = JR_lit("IMAGE_ACTION_OUTPUT_NAME");
   
   ImageActionScriptOutputData_SAVE = JR_lit("SAVE_IMAGE_ACTION_OUTPUT_NAME");
   
   ImageActionScriptOutputData_DISPLAY = JR_lit("DISPLAY_IMAGE_ACTION_OUTPUT_NAME");
   
   ImageActionScriptOutputData_TYPE = JR_lit("TYPE_IMAGE_ACTION_OUTPUT_NAME");
   
   ImageActionScriptOutputData_TYPES = JR_lit("TYPES_IMAGE_ACTION_OUTPUT_NAME");
}


