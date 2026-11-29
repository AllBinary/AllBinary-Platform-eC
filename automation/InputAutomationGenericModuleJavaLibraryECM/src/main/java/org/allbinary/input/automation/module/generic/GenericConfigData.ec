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
// package org.allbinary.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GenericConfigData : JObject
{
public:
   GenericConfigData jinit_GenericConfigData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString GenericConfigData_RELATIVE_PATH;
JString GenericConfigData_CONFIG_PATH;
JString GenericConfigData_MODULE_RELATIVE_PATH;
JString GenericConfigData_GAME_MODULE_RELATIVE_PATH;
JString GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATH;
JString GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATH;

void GenericConfigData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericConfigData_RELATIVE_PATH = JR_lit("./");
   
   GenericConfigData_CONFIG_PATH = JR_lit("modules/configs/");
   
   GenericConfigData_MODULE_RELATIVE_PATH = JR_concat(JR_ofString(JR_concat(JR_ofString((GenericConfigData_jclinit(), GenericConfigData_RELATIVE_PATH)), JR_ofString((GenericConfigData_jclinit(), GenericConfigData_CONFIG_PATH)))), JR_ofString(JR_lit("allbinary/input/automation/module/")));
   
   GenericConfigData_GAME_MODULE_RELATIVE_PATH = JR_concat(JR_ofString((GenericConfigData_jclinit(), GenericConfigData_MODULE_RELATIVE_PATH)), JR_ofString(JR_lit("game/")));
   
   GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATH = JR_concat(JR_ofString((GenericConfigData_jclinit(), GenericConfigData_GAME_MODULE_RELATIVE_PATH)), JR_ofString(JR_lit("mmog/")));
   
   GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATH = JR_lit("free/");
}


