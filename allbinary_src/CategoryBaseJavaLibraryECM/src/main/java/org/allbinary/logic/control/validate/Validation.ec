/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.control.validate
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ValidationInterface"
import "CommonStrings"
import "Node"
import "Document"

public class Validation : JObject
{
public:
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationInterface") || JObject::jimplements(jname);
   }

   void jfields_Validation()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   Validation jinit_Validation_0()
   {
      jinit_JObject_0();
      jfields_Validation();
      return this;
   }
   virtual Boolean isValid()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Node toValidationInfoNode(Document document)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Document toValidationInfoDoc()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString validationInfo()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void Validation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


