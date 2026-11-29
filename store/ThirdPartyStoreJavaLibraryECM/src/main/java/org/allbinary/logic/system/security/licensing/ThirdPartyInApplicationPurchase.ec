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
import "ThirdPartyInApplicationPurchaseInterface"
import "LockableFeature"
import "StringUtil"

public class ThirdPartyInApplicationPurchase : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ThirdPartyInApplicationPurchaseInterface") || JObject::jimplements(jname);
   }

   ThirdPartyInApplicationPurchase jinit_ThirdPartyInApplicationPurchase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool isPurchased(LockableFeature lockableFeature)
   {
        return false;
   }
   virtual void onCreate(JObject anyType, JObject stateObject)
   {
   }
   virtual void onDestroy()
   {
   }
   virtual void onStart()
   {
   }
   virtual void onActivityResult(int requestCode, int resultCode, JObject dataObject)
   {
   }
   virtual void onSaveInstanceState(JObject anyType)
   {
   }
   virtual void onStop()
   {
   }
   virtual void requestPurchase(LockableFeature lockableFeature)
   {
   }
   virtual void requestReceipts()
   {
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
   virtual void requestProducts()
   {
   }
};


void ThirdPartyInApplicationPurchase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


