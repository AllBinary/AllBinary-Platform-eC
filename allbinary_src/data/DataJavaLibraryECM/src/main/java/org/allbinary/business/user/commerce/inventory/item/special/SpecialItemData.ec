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
// package org.allbinary.business.user.commerce.inventory.item.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class SpecialItemData : JObject
{
public:

   SpecialItemData jinit_SpecialItemData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString SpecialItemData_START_TIME;
JString SpecialItemData_END_TIME;

void SpecialItemData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SpecialItemData_START_TIME = JR_lit("SPECIALITEM_START_TIME");
   
   SpecialItemData_END_TIME = JR_lit("SPECIALITEM_END_TIME");
}


