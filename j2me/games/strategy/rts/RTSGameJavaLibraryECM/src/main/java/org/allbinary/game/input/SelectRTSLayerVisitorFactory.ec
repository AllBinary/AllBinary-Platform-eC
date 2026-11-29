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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SelectRTSLayerVisitorFactoryInterface"
import "SelectRTSLayerVisitor"
import "Visitor"
import "SelectedRTSLayersPlayerGameInput"

public class SelectRTSLayerVisitorFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SelectRTSLayerVisitorFactoryInterface") || JObject::jimplements(jname);
   }
   SelectRTSLayerVisitorFactory jinit_SelectRTSLayerVisitorFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Visitor create(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
   {
        return (SelectRTSLayerVisitor { }).jinit_SelectRTSLayerVisitor_0();
   }
};

SelectRTSLayerVisitorFactory SelectRTSLayerVisitorFactory_instance;

void SelectRTSLayerVisitorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SelectRTSLayerVisitorFactory_instance = (SelectRTSLayerVisitorFactory { }).jinit_SelectRTSLayerVisitorFactory_0();
}

SelectRTSLayerVisitorFactory SelectRTSLayerVisitorFactory_getInstance()
{
        return (SelectRTSLayerVisitorFactory_jclinit(), SelectRTSLayerVisitorFactory_instance);
}


