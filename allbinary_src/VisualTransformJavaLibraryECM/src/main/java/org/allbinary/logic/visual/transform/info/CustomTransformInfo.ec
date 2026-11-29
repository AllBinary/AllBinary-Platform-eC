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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfo"
import "TransformInfoInterface"

public class CustomTransformInfo : TransformInfo
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoInterface") || !strcmp(jname, "TableMappingInterface") || TransformInfo::jimplements(jname);
   }
   CustomTransformInfo jinit_CustomTransformInfo_8(JString outputTypeName, JString inputOutputTypeName, JString inputOutputTypeFile, JString name, JString objectFileName, JString objectConfigFileName, JString templateFileName, JString dataFileName)
   {
      jinit_TransformInfo_0();
      {
      }
      return this;
   }
};


void CustomTransformInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


