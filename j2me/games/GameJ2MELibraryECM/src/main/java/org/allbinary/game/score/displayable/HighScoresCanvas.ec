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
// package org.allbinary.game.score.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandCanvas"
import "HighScoresResultsListener"
import "NullPaintable"
import "Paintable"
import "HighScoreCommandsFactory"
import "SimpleTextPaintable"
import "BasicColorFactory"
import "HighScoresPaintable"
import "HighScoresFactoryInterface"
import "ColorFillBasePaintable"
import "HighScoresHelperBase"
import "GameInfo"
import "HighScoresCanvasInputProcessor"
import "Command"
import "ColorFillPaintableFactory"
import "NoHighScoresFactory"
import "SecondaryThreadPool"
import "HighScoreRunnable"
import "CommandListener"
import "AllBinaryGameLayerManager"
import "HighScoresCanvasInputProcessorFactoryInterface"
import "GameCommandsFactory"
import "Graphics"
import "StringMaker"
import "HighScores"
import "NullHighScoresSingletonFactory"

public class HighScoresCanvas : GameCommandCanvas
{
public:
   Paintable paintable;
   HighScoreCommandsFactory highScoreCommandsFactory;
   SimpleTextPaintable waitPaintable;
   HighScoresPaintable highScoresPaintable;
   JObject highScoresFactoryInterface;
   ColorFillBasePaintable colorFillPaintable;
   HighScoresHelperBase highScoresHelper;
   GameInfo gameInfo;
   HighScoresCanvasInputProcessor highScoresCanvasInputProcessor;
   Command currentCommand;
   bool hasPainted;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HighScoresResultsListener") || GameCommandCanvas::jimplements(jname);
   }

   void jfields_HighScoresCanvas()
   {
      BasicColorFactory jtemp1;
    this.paintable = NullPaintable_getInstance();
    this.highScoreCommandsFactory = HighScoreCommandsFactory_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.waitPaintable = (SimpleTextPaintable { }).jinit_SimpleTextPaintable_2(this.commonStrings.PLEASE_WAIT_FOR_SERVER, jtemp1.WHITE);
    this.highScoresHelper = (HighScoresHelperBase { }).jinit_HighScoresHelperBase_0();
    this.currentCommand = this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[JR_index((void *)(this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS), 0)];
    this.hasPainted = false;
   }
   HighScoresCanvas jinit_HighScoresCanvas_6(JObject commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager, GameInfo gameInfo, HighScoresPaintable paintable, JObject highScoresFactoryInterface, JObject highScoresCanvasInputProcessorFactoryInterface)
   {
      HighScoresPaintable jtemp2;
      ColorFillPaintableFactory jtemp3;
      NoHighScoresFactory jtemp5;
      ThreadPool jtemp6;
      {
        jinit_GameCommandCanvas_4(commandListener, (HighScoresCanvas_jclinit(), HighScoresCanvas_NAME), allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        jfields_HighScoresCanvas();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.highScoresPaintable = paintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresCanvasInputProcessor = ((HighScoresCanvasInputProcessor)((void * (*)(void *, void *))JR_method(highScoresCanvasInputProcessorFactoryInterface, "getInstance1"))(highScoresCanvasInputProcessorFactoryInterface, this));
        this.gameInfo = gameInfo;
        this.waitPaintable.setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor());
        jtemp2 = this.getHighScoresPaintable();
        jtemp2.setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor());
        jtemp3 = ColorFillPaintableFactory_getInstance();
        this.colorFillPaintable = jtemp3.getInstance2(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
        jtemp5 = NoHighScoresFactory_getInstance();
        
        if (JR_len(this.highScoresHelper.getHighScoresArray()) == JR_len(jtemp5.NO_HIGH_SCORES)) {
            this.setPaintable(this.waitPaintable);
        } else {
            this.logUtil.putF(JR_lit("Show HighScores that are already loaded"), this, this.commonStrings.CONSTRUCTOR);
            this.updateCommand(this.currentCommand);
            this.setPaintable(this.getHighScoresPaintable());
        }
        jtemp6 = SecondaryThreadPool_getInstance();
        jtemp6.runTask((HighScoreRunnable { }).jinit_HighScoreRunnable_1(this));
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
      GameCommandsFactory jtemp7;
        this.removeAllCommands();
        jtemp7 = GameCommandsFactory_getInstance();
        this.addCommand_1_Command(jtemp7.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void open()
   {
        GameCommandCanvas::open();
        this.highScoresCanvasInputProcessor.open();
   }
   virtual void close()
   {
        GameCommandCanvas::close();
        this.highScoresCanvasInputProcessor.close();
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
        this.colorFillPaintable.paint(graphics);
        this.paintable.paint(graphics);
        if (this.waitPaintable != this.paintable) {
            this.highScoresCanvasInputProcessor.paint(graphics);
        }
        GameCommandCanvas::paint_1_Graphics(graphics);
        this.hasPainted = 1;
   }
   virtual void executeUpdate()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ((void (*)(void *, void *, void *))JR_method(this.highScoresFactoryInterface, "fetchHighScores"))(this.highScoresFactoryInterface, this.getGameInfo(), this);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   HighScoresPaintable getHighScoresPaintable()
   {
        return this.highScoresPaintable;
   }
   virtual void setHighScoresArray(HighScores * highScoresArray)
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (highScoresArray != null) {
                jtemp10 = (StringMaker { }).jinit_StringMaker_0();
                jtemp9 = jtemp10.append(this.commonStrings.START);
                jtemp8 = jtemp9.appendint(JR_len(highScoresArray));
                this.logUtil.putF(jtemp8.toString(), this, JR_lit("setHighScoresArray"));
            } else {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("setHighScoresArray"));
            }
            this.highScoresHelper.setHighScoresArray((void *)(highScoresArray));
            this.updateCommand(this.currentCommand);
            this.setPaintable(this.getHighScoresPaintable());
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void updateCommand(Command command)
   {
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      HighScoresPaintable jtemp14;
      HighScoresPaintable jtemp15;
        GameCommandsFactory gameCommandsFactory;
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(this.commonStrings.START);
        jtemp11 = jtemp12.append(this.stringUtil.toString1(command));
        this.logUtil.putF(jtemp11.toString(), this, this.commonStrings.UPDATE);
        gameCommandsFactory = GameCommandsFactory_getInstance();
        if (this.highScoreCommandsFactory.isHighScoreCommand(command)) {
            int index;
            int nextIndex;
            HighScores * highScoresArray;
            index = this.highScoreCommandsFactory.getIndex(command);
            nextIndex = index + 1;
            highScoresArray = (void *)(this.highScoresHelper.getHighScoresArray());
            if (nextIndex >= JR_len(highScoresArray)) {
                nextIndex = 0;
            }
            if (JR_len(highScoresArray) > 0) {
                jtemp15 = this.getHighScoresPaintable();
                jtemp15.setHighScores(highScoresArray[JR_index((void *)(highScoresArray), index)]);
            } else {
                jtemp14 = this.getHighScoresPaintable();
                jtemp14.setHighScores(NullHighScoresSingletonFactory_getInstance());
            }
            if (index != nextIndex) {
                this.removeAllCommands();
                this.addCommand_1_Command(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
                this.addCommand_1_Command(this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[JR_index((void *)(this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS), nextIndex)]);
            }
        }
        this.currentCommand = command;
        this.close();
        GameCommandCanvas::initMenu();
        this.open();
        this.repaintBehavior.onChangeRepaint(this);
   }
   virtual GameInfo getGameInfo()
   {
        return this.gameInfo;
   }
   void setPaintable(Paintable paintable)
   {
        this.paintable = paintable;
        this.repaintBehavior.onChangeRepaint(this);
   }
};

JString HighScoresCanvas_NAME;

void HighScoresCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HighScoresCanvas_NAME = JR_lit("HighScoresCanvas");
}


