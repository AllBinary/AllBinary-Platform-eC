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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LockableFeature"
import "StringUtil"

public class InApplicationPurchaseFactory : JObject
{
public:
   InApplicationPurchaseFactory jinit_InApplicationPurchaseFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init(JObject anyType, JObject stateObject)
   {
   }
   virtual void onCreate(JObject anyType, JObject stateObject)
   {
   }
   virtual void onStart()
   {
   }
   virtual void onResult(int requestCode, int resultCode, JObject data)
   {
   }
   virtual void onSaveState(JObject anyType)
   {
   }
   virtual void onStop()
   {
   }
   virtual void onDestroy()
   {
   }
   virtual void purchase(LockableFeature lockableFeature)
   {
   }
   virtual bool isPurchased(LockableFeature lockableFeature)
   {
        return false;
   }
   virtual void add(LockableFeature lockableFeature)
   {
   }
   virtual JString getUserName()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual bool isEnabled()
   {
        return false;
   }
};

InApplicationPurchaseFactory InApplicationPurchaseFactory_instance;

void InApplicationPurchaseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InApplicationPurchaseFactory_instance = (InApplicationPurchaseFactory { }).jinit_InApplicationPurchaseFactory_0();
}

InApplicationPurchaseFactory InApplicationPurchaseFactory_getInstance()
{
        return (InApplicationPurchaseFactory_jclinit(), InApplicationPurchaseFactory_instance);
}


