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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HighScoresCanvasInputProcessorFactoryInterface"
import "HighScoresCanvasLevelChangeInputProcessor"
import "HighScoresCanvasInputProcessor"
import "HighScoresCanvas"

public class HighScoresCanvasChangeLevelInputProcessorFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HighScoresCanvasInputProcessorFactoryInterface") || JObject::jimplements(jname);
   }

   HighScoresCanvasChangeLevelInputProcessorFactory jinit_HighScoresCanvasChangeLevelInputProcessorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual HighScoresCanvasInputProcessor getInstance1(HighScoresCanvas highScoresCanvas)
   {
        return (HighScoresCanvasLevelChangeInputProcessor { }).jinit_HighScoresCanvasLevelChangeInputProcessor_1(highScoresCanvas);
   }
};


void HighScoresCanvasChangeLevelInputProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


