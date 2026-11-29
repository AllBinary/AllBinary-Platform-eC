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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class NameSpaceRequestParamData : JObject
{
public:
   NameSpaceRequestParamData jinit_NameSpaceRequestParamData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString NameSpaceRequestParamData_NAME;
JString NameSpaceRequestParamData_VALUE;
JString NameSpaceRequestParamData_PROPERTIES;
JString NameSpaceRequestParamData_SEP;
JString NameSpaceRequestParamData_PROPERTIESSEPARATOR;
JString NameSpaceRequestParamData_DOCUMENT;

void NameSpaceRequestParamData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NameSpaceRequestParamData_NAME = JR_lit("NAMESPACE_REQUESTDATA_NAME");
   
   NameSpaceRequestParamData_VALUE = JR_lit("INPUT_VALUE");
   
   NameSpaceRequestParamData_PROPERTIES = JR_lit("_PROPERTIES_");
   
   NameSpaceRequestParamData_SEP = JR_lit("_DOT_");
   
   NameSpaceRequestParamData_PROPERTIESSEPARATOR = JR_lit("_PROPDOT_");
   
   NameSpaceRequestParamData_DOCUMENT = JR_lit("NAMESPACE_REQUESTDATA_DOCUMENT");
}


