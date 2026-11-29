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
// package org.allbinary.logic.control.contraints.display.browser
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class DisplayInBrowserContraintsData : JObject
{
public:
   DisplayInBrowserContraintsData jinit_DisplayInBrowserContraintsData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString DisplayInBrowserContraintsData_NAME;
JString DisplayInBrowserContraintsData_FRAMEABLE;
JString DisplayInBrowserContraintsData_MOUNTABLE;
JString DisplayInBrowserContraintsData_QUICKFRAMEABLE;
JString DisplayInBrowserContraintsData_MOUNTABLELINK;

void DisplayInBrowserContraintsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DisplayInBrowserContraintsData_NAME = JR_lit("DISPLAYBROWSERCONSTRAINTS_NAME");
   
   DisplayInBrowserContraintsData_FRAMEABLE = JR_lit("DISPLAYBROWSERCONSTRAINTS_FRAMEABLE");
   
   DisplayInBrowserContraintsData_MOUNTABLE = JR_lit("DISPLAYBROWSERCONSTRAINTS_MOUNTABLE");
   
   DisplayInBrowserContraintsData_QUICKFRAMEABLE = JR_lit("DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE");
   
   DisplayInBrowserContraintsData_MOUNTABLELINK = JR_lit("DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK");
}


