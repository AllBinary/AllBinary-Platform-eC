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
// package org.allbinary.game.score.remote
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RemoteHighScoresSubmissionProcessor"
import "RemoteHighScoresSubmissionProcessorInterface"

public class RemoteHighScoresSubmissionProcessorFactory : JObject
{
public:

   RemoteHighScoresSubmissionProcessorFactory jinit_RemoteHighScoresSubmissionProcessorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JObject RemoteHighScoresSubmissionProcessorFactory_SINGLETON;

void RemoteHighScoresSubmissionProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RemoteHighScoresSubmissionProcessorFactory_SINGLETON = (RemoteHighScoresSubmissionProcessor { }).jinit_RemoteHighScoresSubmissionProcessor_0();
}

JObject RemoteHighScoresSubmissionProcessorFactory_getInstance()
{
        return (RemoteHighScoresSubmissionProcessorFactory_jclinit(), RemoteHighScoresSubmissionProcessorFactory_SINGLETON);
}


