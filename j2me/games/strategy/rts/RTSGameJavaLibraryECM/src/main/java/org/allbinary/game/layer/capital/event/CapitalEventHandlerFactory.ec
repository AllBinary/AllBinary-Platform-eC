/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.capital.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CapitalEventHandler"
import "Group"

public class CapitalEventHandlerFactory : JObject
{
public:

   CapitalEventHandlerFactory jinit_CapitalEventHandlerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

CapitalEventHandler * CapitalEventHandlerFactory_capitalEventHandlerArray;

void CapitalEventHandlerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CapitalEventHandlerFactory_capitalEventHandlerArray = ((CapitalEventHandler *) JR_newArray(sizeof(CapitalEventHandler), 10));
   {
        { int index; for (index = JR_len((CapitalEventHandlerFactory_jclinit(), CapitalEventHandlerFactory_capitalEventHandlerArray)) - 1; index >= 0; index--) {
            (CapitalEventHandlerFactory_jclinit(), CapitalEventHandlerFactory_capitalEventHandlerArray)[index] = (CapitalEventHandler { }).jinit_CapitalEventHandler_0();
        } }
   }
}

CapitalEventHandler CapitalEventHandlerFactory_getInstance1(Group groupInterface)
{
        int groupId;
        groupId = ((int) groupInterface.getGroupId());
        return (CapitalEventHandlerFactory_jclinit(), CapitalEventHandlerFactory_capitalEventHandlerArray)[groupId];
}

void CapitalEventHandlerFactory_removeAll()
{
      CapitalEventHandler jtemp1;
        { int index; for (index = JR_len((CapitalEventHandlerFactory_jclinit(), CapitalEventHandlerFactory_capitalEventHandlerArray)) - 1; index >= 0; index--) {
            jtemp1 = (CapitalEventHandlerFactory_jclinit(), CapitalEventHandlerFactory_capitalEventHandlerArray)[index];
            jtemp1.removeAllListeners();
        } }
}


