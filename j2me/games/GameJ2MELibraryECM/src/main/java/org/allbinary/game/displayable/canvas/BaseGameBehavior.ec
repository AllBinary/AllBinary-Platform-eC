/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DemoGameBehavior"
import "GameAdStateFactory"
import "GameAdState"
import "Features"
import "OpenGLFeatureFactory"
import "CurrentDisplayableFactory"
import "AllBinaryGameCanvas"
import "AbeClientInformationInterface"

public class BaseGameBehavior : DemoGameBehavior
{
public:

   BaseGameBehavior jinit_BaseGameBehavior_0()
   {
      jinit_DemoGameBehavior_0();
      return this;
   }
   virtual void init()
   {
      GameAdStateFactory jtemp1;
        GameAdState gameAdState;
        jtemp1 = GameAdStateFactory_getInstance();
        gameAdState = jtemp1.getCurrentInstance();
        gameAdState.playingAdState();
   }
   virtual void pause(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      OpenGLFeatureFactory jtemp2;
        Features features;
        features = Features_getInstance();
        jtemp2 = OpenGLFeatureFactory_getInstance();
        if (features.isDefault(jtemp2.OPENGL_AS_GAME_THREAD)) {
            CurrentDisplayableFactory currentDisplayableFactory;
            currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
            currentDisplayableFactory.setRunnable(allBinaryGameCanvas.gamePauseRunnable);
        }
   }
   virtual void unPause(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      Features jtemp3;
      OpenGLFeatureFactory jtemp4;
        jtemp4 = OpenGLFeatureFactory_getInstance();
        jtemp3 = Features_getInstance();
        if (jtemp3.isDefault(jtemp4.OPENGL_AS_GAME_THREAD)) {
            CurrentDisplayableFactory currentDisplayableFactory;
            currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
            currentDisplayableFactory.setRunnable(allBinaryGameCanvas.gameRunnable);
            currentDisplayableFactory.setDisplayable(allBinaryGameCanvas);
        }
   }
   virtual void updateTouch(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.updateTouch2();
   }
   virtual void updateScreenButtonPaintable(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.updateScreenButtonPaintable2();
   }
   virtual void setGameState(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.updateGameState();
   }
   virtual void removeAllGameKeyInputListeners(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.removeAllGameKeyInputListeners2();
   }
   virtual void updateEndGameProcessor(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.updateEndGameProcessor2();
   }
   virtual void buildGame(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.buildGame2();
   }
   virtual void run(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.run2();
   }
   virtual void setHighScore(JObject abeClientInformation, AllBinaryGameCanvas allBinaryGameCanvas, JString name, int64 score, bool autoSubmit, bool isLast)
   {
        allBinaryGameCanvas.setHighScore2(abeClientInformation, name, score, autoSubmit, isLast);
   }
};

BaseGameBehavior BaseGameBehavior_instanceC;

void BaseGameBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BaseGameBehavior_instanceC = (BaseGameBehavior { }).jinit_BaseGameBehavior_0();
}

DemoGameBehavior BaseGameBehavior_getInstance()
{
        return (BaseGameBehavior_jclinit(), BaseGameBehavior_instanceC);
}


