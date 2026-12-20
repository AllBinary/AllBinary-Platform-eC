// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandsFactory"
import "Canvas"

public class MultiPlayerGameFeatureFactory : JObject
{
public:
   MultiPlayerGameFeatureFactory jinit_MultiPlayerGameFeatureFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void addCommands(JObject anyType)
   {
        GameCommandsFactory gameCommandsFactory;
        Canvas canvas;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        canvas = ((Canvas)(anyType));
        canvas.addCommand_1_Command(gameCommandsFactory.QUIT_COMMAND);
   }
};

MultiPlayerGameFeatureFactory MultiPlayerGameFeatureFactory_instance;

void MultiPlayerGameFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MultiPlayerGameFeatureFactory_instance = (MultiPlayerGameFeatureFactory { }).jinit_MultiPlayerGameFeatureFactory_0();
}

MultiPlayerGameFeatureFactory MultiPlayerGameFeatureFactory_getInstance()
{
        return (MultiPlayerGameFeatureFactory_jclinit(), MultiPlayerGameFeatureFactory_instance);
}


