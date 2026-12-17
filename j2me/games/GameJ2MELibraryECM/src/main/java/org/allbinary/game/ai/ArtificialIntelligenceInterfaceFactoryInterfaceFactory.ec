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
// package org.allbinary.game.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "BasicAI"
import "ArtificialIntelligenceInterfaceFactoryInterface"
import "ABHashtable"

public class ArtificialIntelligenceInterfaceFactoryInterfaceFactory : JObject
{
public:
   BasicArrayList list;

   void jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
   {
      BasicArrayListUtil jtemp1;
    jtemp1 = BasicArrayListUtil_getInstance();
    this.list = jtemp1.getImmutableInstance();
   }

   ArtificialIntelligenceInterfaceFactoryInterfaceFactory jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0()
   {
      jinit_JObject_0();
      jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
      return this;
   }
   virtual void clear()
   {
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   virtual JObject getInstanceFromCollection(ABHashtable hashtable)
   {
        Integer typeInteger;
        int type;
        JObject artificialIntelligenceInterfaceFactoryInterface;
        typeInteger = ((Integer)(hashtable.get_(((JObject)((BasicAI_jclinit(), BasicAI_ID))))));
        type = typeInteger.intValue();
        artificialIntelligenceInterfaceFactoryInterface = ((JObject)(this.list.objectArray[JR_index((void *)(this.list.objectArray), type - 1)]));
        return artificialIntelligenceInterfaceFactoryInterface;
   }
   virtual void add(JObject artificialIntelligenceInterfaceFactoryInterface)
   {
        this.list.add(artificialIntelligenceInterfaceFactoryInterface);
   }
};

ArtificialIntelligenceInterfaceFactoryInterfaceFactory ArtificialIntelligenceInterfaceFactoryInterfaceFactory_SINGLETON;

void ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ArtificialIntelligenceInterfaceFactoryInterfaceFactory_SINGLETON = (ArtificialIntelligenceInterfaceFactoryInterfaceFactory { }).jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0();
}

ArtificialIntelligenceInterfaceFactoryInterfaceFactory ArtificialIntelligenceInterfaceFactoryInterfaceFactory_getInstance()
{
        return (ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jclinit(), ArtificialIntelligenceInterfaceFactoryInterfaceFactory_SINGLETON);
}


