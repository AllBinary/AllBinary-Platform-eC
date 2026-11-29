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
// package org.allbinary.game.layer.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ImageCache"
import "BaseResourceAnimationInterfaceFactoryInterfaceFactory"

public class OnDemandResources : JObject
{
public:
   LogUtil logUtil;

   void jfields_OnDemandResources()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OnDemandResources jinit_OnDemandResources_0()
   {
      jinit_JObject_0();
      jfields_OnDemandResources();
      {
      }
      return this;
   }
   virtual void waitFor()
   {
   }
   virtual void init()
   {
   }
   virtual int initAt(ImageCache imageCache, BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory, int portion, JString loadingString, int index)
   {
        return 0;
   }
};

OnDemandResources OnDemandResources_NULL_ON_DEMAND_RESOURCES;

void OnDemandResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OnDemandResources_NULL_ON_DEMAND_RESOURCES = (OnDemandResources { }).jinit_OnDemandResources_0();
}


