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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandCanvas"
import "InputMappingInterface"
import "ProcessPaintable"
import "Command"
import "StringUtil"
import "InputMappingHelpPaintable"
import "ColorFillBasePaintable"
import "PersistentInputMapping"
import "GameKeyFactory"
import "GameKey"
import "AbeClientInformationInterface"
import "Input"
import "PlatformInputMappingFactory"
import "ColorFillPaintableFactory"
import "CommandListener"
import "AllBinaryGameLayerManager"
import "HelpPaintable"
import "GameCommandsFactory"
import "GameInputMappingInstructionsCanvas"
import "InputFactory"
import "StringMaker"
import "BasicArrayList"
import "Graphics"

public class GameInputMappingCanvas : GameCommandCanvas
{
public:
   ProcessPaintable paintable;
   InputMappingHelpPaintable helpPaintable;
   ColorFillBasePaintable colorFillPaintable;
   PersistentInputMapping inputMapping;
   GameKey NONE;
   JObject abeClientInformation;
   GameKey selectedGameKey;
   Input selectedInput;
   InputFactory inputFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputMappingInterface") || GameCommandCanvas::jimplements(jname);
   }

   void jfields_GameInputMappingCanvas()
   {
      GameKeyFactory jtemp3;
    jtemp3 = GameKeyFactory_getInstance();
    this.NONE = jtemp3.NONE;
    this.selectedGameKey = this.NONE;
    this.selectedInput = this.NONE;
    this.inputFactory = InputFactory_getInstance();
   }
   GameInputMappingCanvas jinit_GameInputMappingCanvas_4(JObject abeClientInformation, JObject commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager, HelpPaintable helpPaintable)
   {
      PlatformInputMappingFactory jtemp4;
      ColorFillPaintableFactory jtemp5;
      {
        jinit_GameCommandCanvas_4(commandListener, (GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_NAME), allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        jfields_GameInputMappingCanvas();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        if (helpPaintable == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Help Paintable Exception")));
        }
        this.abeClientInformation = abeClientInformation;
        this.helpPaintable = ((InputMappingHelpPaintable)(helpPaintable));
        jtemp4 = PlatformInputMappingFactory_getInstance();
        this.inputMapping = jtemp4.getPersistentInputMappingInstance();
        this.paintable = (ProcessPaintable { }).jinit_ProcessPaintable_0();
        jtemp5 = ColorFillPaintableFactory_getInstance();
        this.colorFillPaintable = jtemp5.getInstance2(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
      }
      return this;
   }
   virtual void close()
   {
        GameCommandCanvas::close();
        this.paintable.process();
        this.selectedGameKey = this.NONE;
        this.selectedInput = this.NONE;
        this.update();
   }
   virtual void initCommands(JObject cmdListener)
   {
      GameCommandsFactory jtemp6;
        this.removeAllCommands();
        jtemp6 = GameCommandsFactory_getInstance();
        this.addCommand_1_Command(jtemp6.CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand_1_Command((GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DEFAULT));
        this.addCommand_1_Command((GameInputMappingInstructionsCanvas_jclinit(), GameInputMappingInstructionsCanvas_DISPLAY));
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void keyPressed_1_int(int keyCode)
   {
        this.keyPressedByDevice(keyCode, 0);
   }
   virtual void keyReleased_1_int(int keyCode)
   {
        this.keyReleasedByDevice(keyCode, 0);
   }
   virtual void keyRepeated_1_int(int keyCode)
   {
        this.keyRepeatedByDevice(keyCode, 0);
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
        this.addGameKey(keyCode, false);
        GameCommandCanvas::keyPressedByDevice(keyCode, 0);
   }
   void addGameKey(int keyCode, bool repeated)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameKey gameKey;
            Input input;
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(JR_lit("Raw Device Key Code: "));
            jtemp7 = jtemp8.append(Integer_toHexString(keyCode));
            this.logUtil.putF(jtemp7.toString(), this, this.gameInputStrings.ADD_KEY_EVENT);
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            input = this.inputFactory.getInstanceById(keyCode);
            this.processInputMapping(gameKey, input);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Key Event Error"), this, this.gameInputStrings.ADD_KEY_EVENT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void processInputMapping(GameKey gameKey, Input input)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Start Passed GameKey: "));
        stringBuffer.append(this.stringUtil.toString1(gameKey));
        stringBuffer.append(JR_lit(" Input: "));
        stringBuffer.append(this.stringUtil.toString1(input));
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.PROCESS);
        if (this.selectedGameKey != this.NONE) {
            this.gameActionCrud(gameKey, input);
        } else {
            this.setSelectedAction(gameKey);
        }
   }
   void setSelectedAction(GameKey gameKey)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(JR_lit("Selected GameKey: "));
        jtemp10 = jtemp11.append(this.stringUtil.toString1(gameKey));
        this.logUtil.putF(jtemp10.toString(), this, JR_lit("setSelectedAction"));
        this.selectedGameKey = gameKey;
        this.selectedInput = this.NONE;
        this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint(this);
   }
   void gameActionCrud(GameKey gameKey, Input input)
   {
      InputToGameKeyMapping jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Start GameKey: "));
        stringBuffer.append(this.stringUtil.toString1(this.selectedGameKey));
        stringBuffer.append(JR_lit(" Input: "));
        stringBuffer.append(this.stringUtil.toString1(this.selectedInput));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("gameActionCrud"));
        if (this.selectedInput == this.NONE) {
            BasicArrayList list;
            bool isInputAlreadyMappedToSelectedAction;
            jtemp13 = this.inputMapping.getInputMapping();
            list = jtemp13.getMappedInput(this.selectedGameKey);
            isInputAlreadyMappedToSelectedAction = list.contains(input);
            if (isInputAlreadyMappedToSelectedAction) {
                jtemp16 = (StringMaker { }).jinit_StringMaker_0();
                jtemp15 = jtemp16.append(JR_lit("Already Mapped Input: "));
                jtemp14 = jtemp15.append(this.stringUtil.toString1(input));
                this.logUtil.putF(jtemp14.toString(), this, JR_lit("gameActionCrud"));
                this.selectedInput = input;
                this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
                this.repaintBehavior.onChangeRepaint(this);
            } else {
                this.addNewMapping(gameKey, input);
            }
        } else if (this.inputMapping.isDelete(input)) {
            this.deleteCurrentMapping();
        } else {
            this.setSelectedAction(gameKey);
        }
   }
   void addNewMapping(GameKey gameKey, Input input)
   {
      InputToGameKeyMapping jtemp17;
      InputToGameKeyMapping jtemp18;
        JString METHOD_NAME;
        bool isInputAlreadyMapped;
        METHOD_NAME = JR_lit("addNewMapping");
        this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME);
        jtemp17 = this.inputMapping.getInputMapping();
        isInputAlreadyMapped = jtemp17.isMapped(input);
        if (!isInputAlreadyMapped && !this.inputMapping.isSystemInput(input)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Add Key Mapping : GameKey: "));
            stringBuffer.append(this.stringUtil.toString1(this.selectedGameKey));
            stringBuffer.append(JR_lit(" Input: "));
            stringBuffer.append(this.stringUtil.toString1(this.selectedInput));
            this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
            jtemp18 = this.inputMapping.getInputMapping();
            jtemp18.add(this.selectedGameKey, input);
            this.selectedInput = input;
            this.update();
        } else {
            this.logUtil.putF(JR_lit("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to"), this, METHOD_NAME);
            this.setSelectedAction(gameKey);
        }
   }
   void deleteCurrentMapping()
   {
      InputToGameKeyMapping jtemp19;
      InputToGameKeyMapping jtemp20;
        JString METHOD_NAME;
        BasicArrayList list;
        METHOD_NAME = JR_lit("deleteCurrentMapping");
        jtemp19 = this.inputMapping.getInputMapping();
        list = jtemp19.getMappedInput(this.selectedGameKey);
        if (list.size() > 1) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Start GameKey: "));
            stringBuffer.append(JR_lit("Remove Key Mapping: GameKey: "));
            stringBuffer.append(this.stringUtil.toString1(this.selectedGameKey));
            stringBuffer.append(JR_lit(" Input: "));
            stringBuffer.append(this.stringUtil.toString1(this.selectedInput));
            this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
            jtemp20 = this.inputMapping.getInputMapping();
            jtemp20.remove(this.selectedGameKey, this.selectedInput);
            this.selectedInput = this.NONE;
            this.update();
        } else {
            this.logUtil.putF(JR_lit("Can't Remove Last Key Mapping"), this, METHOD_NAME);
        }
   }
   virtual void setDefault()
   {
        this.inputMapping.setDefault(this.abeClientInformation);
        this.helpPaintable.update(this.NONE, this.NONE);
        this.repaintBehavior.onChangeRepaint(this);
   }
   virtual void update()
   {
        this.inputMapping.update(this.abeClientInformation);
        this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint(this);
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
        this.colorFillPaintable.paint(graphics);
        this.helpPaintable.paint(graphics);
        this.paintable.paint(graphics);
        GameCommandCanvas::paint_1_Graphics(graphics);
   }
};

JString GameInputMappingCanvas_NAME;
Command GameInputMappingCanvas_DISPLAY;
Command GameInputMappingCanvas_DEFAULT;

void GameInputMappingCanvas_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      StringUtil jtemp2;
   if (jdone) return;
   jdone = true;
   
   GameInputMappingCanvas_NAME = JR_lit("GameInputMappingCanvas");
   jtemp1 = StringUtil_getInstance();
    
   GameInputMappingCanvas_DISPLAY = (Command { }).jinit_Command_4(JR_lit("Controls"), jtemp1.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 2);
   jtemp2 = StringUtil_getInstance();
    
   GameInputMappingCanvas_DEFAULT = (Command { }).jinit_Command_4(JR_lit("Default"), jtemp2.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 2);
}


