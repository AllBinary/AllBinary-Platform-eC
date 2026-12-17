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
// package org.allbinary.game.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "DisplayChangeEventHandler"
import "DisplayChangeEventListener"
import "BasicEventHandler"

public class GameLevelDisplayChangeEventListenersFactory : JObject
{
public:
   BasicArrayList list;

   void jfields_GameLevelDisplayChangeEventListenersFactory()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   GameLevelDisplayChangeEventListenersFactory jinit_GameLevelDisplayChangeEventListenersFactory_0()
   {
      jinit_JObject_0();
      jfields_GameLevelDisplayChangeEventListenersFactory();
      return this;
   }
   virtual void add(JObject displayChangeEventListener)
   {
      DisplayChangeEventHandler jtemp1;
        this.list.add(displayChangeEventListener);
        jtemp1 = DisplayChangeEventHandler_getInstance();
        jtemp1.addListenerInterface(displayChangeEventListener);
   }
   virtual void clear()
   {
        BasicEventHandler displayChangeEventHandler;
        JObject displayChangeEventListener;
        displayChangeEventHandler = DisplayChangeEventHandler_getInstance();
        displayChangeEventListener = null;
        
        { int index; for (index = this.list.size(); --index >= 0; ) {
            displayChangeEventListener = ((JObject)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
            displayChangeEventHandler.removeListener(displayChangeEventListener);
        } }
        this.list.clear();
   }
};

GameLevelDisplayChangeEventListenersFactory GameLevelDisplayChangeEventListenersFactory_instance;

void GameLevelDisplayChangeEventListenersFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameLevelDisplayChangeEventListenersFactory_instance = (GameLevelDisplayChangeEventListenersFactory { }).jinit_GameLevelDisplayChangeEventListenersFactory_0();
}

GameLevelDisplayChangeEventListenersFactory GameLevelDisplayChangeEventListenersFactory_getInstance()
{
        return (GameLevelDisplayChangeEventListenersFactory_jclinit(), GameLevelDisplayChangeEventListenersFactory_instance);
}


