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
// package org.allbinary.logic.control.validate
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ValidatorBaseInterface"
import "BooleanFactory"
import "StringUtil"
import "StdUtil"
import "ABHashtable"
import "BasicArrayListUtil"
import "BasicArrayList"

public class ValidatorBase : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidatorBaseInterface") || JObject::jimplements(jname);
   }
   ValidatorBase jinit_ValidatorBase_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Boolean isValid()
   {
      BooleanFactory jtemp1;
        jtemp1 = BooleanFactory_getInstance();
        return jtemp1.TRUE;
   }
   virtual JString validationInfo()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual ABHashtable toHashtable()
   {
      StdUtil jtemp3;
        jtemp3 = StdUtil_getInstance();
        return jtemp3.NULL_TABLE;
   }
   virtual BasicArrayList toList()
   {
      BasicArrayListUtil jtemp4;
        jtemp4 = BasicArrayListUtil_getInstance();
        return jtemp4.getImmutableInstance();
   }
};

ValidatorBase ValidatorBase_instance;

void ValidatorBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ValidatorBase_instance = (ValidatorBase { }).jinit_ValidatorBase_0();
}

ValidatorBase ValidatorBase_getInstance()
{
        return (ValidatorBase_jclinit(), ValidatorBase_instance);
}


