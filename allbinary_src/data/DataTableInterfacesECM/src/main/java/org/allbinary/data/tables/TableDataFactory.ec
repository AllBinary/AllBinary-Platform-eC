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
// package org.allbinary.data.tables
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonPhoneStrings"

public class TableDataFactory : JObject
{
public:
   JString INTEGER_MAX_VALUE_STRING;
   JString ZERO_STRING;

   void jfields_TableDataFactory()
   {
      CommonPhoneStrings jtemp1;
    this.INTEGER_MAX_VALUE_STRING = JR_ofInt((Integer_jclinit(), Integer_MAX_VALUE));
    jtemp1 = CommonPhoneStrings_getInstance();
    this.ZERO_STRING = jtemp1.ZERO;
   }

   TableDataFactory jinit_TableDataFactory_0()
   {
      jinit_JObject_0();
      jfields_TableDataFactory();
      return this;
   }
};

TableDataFactory TableDataFactory_instance;

void TableDataFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TableDataFactory_instance = (TableDataFactory { }).jinit_TableDataFactory_0();
}

TableDataFactory TableDataFactory_getInstance()
{
        return (TableDataFactory_jclinit(), TableDataFactory_instance);
}


