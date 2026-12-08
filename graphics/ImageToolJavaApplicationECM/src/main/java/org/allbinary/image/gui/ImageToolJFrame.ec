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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JFrame"
import "FileJDialogListenerInterface"
import "LogUtil"
import "CommonStrings"
import "ImageProcessorInputCompositeInterface"
import "FileJDialog"
import "ImageProcessorInput"
import "CommonPhoneStrings"
import "JDialog"
import "JLabel"
import "JTextField"
import "JButton"
import "JPanel"
import "JMenuBar"
import "JMenu"
import "JMenuItem"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "WindowConstants"
import "GridLayout"
import "ImageUnifierJPanel"
import "ImageAnalysis"
import "ImageAnalysisResults"
import "ImageAnalysisResultsJPanel"
import "Arrays"
import "Comparator"
import "File"
import "BufferedImage"
import "ImageIO"
import "RotationSpriteImageJPanel"
import "SpriteSplitterImageJPanel"
import "RotationImageJPanel"
import "ResizeImageJPanel"
import "CreateIconImagesJPanel"
import "CanvasImageJPanel"
import "MirrorSpriteImageJPanel"
import "MirrorImageJPanel"
import "ColorRange"
import "ColorRangeInterface"

public class ImageToolJFrame : JFrame
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   FileJDialog fileJDialog;
   ImageProcessorInput imageProcessorInput;
   JDialog analysisActionJDialog;
   JMenuItem analyzeJMenuItem;
   JLabel blueJLabel;
   JLabel colorRangeJLabel;
   JMenuItem createStripImageJMenuItem;
   JMenu fileJMenu;
   JMenuItem generateSpriteSplitterMenuItem;
   JMenuItem generateRotationMenuItem;
   JMenuItem generateMirrorSpriteMenuItem;
   JMenuItem generateRotationSpriteJMenuItem;
   JLabel greenJLabel;
   JPanel jPanel1;
   JMenuBar mainJMenuBar;
   JTextField maxBlueJTextField;
   JTextField maxGreenJTextField;
   JLabel maxJLabel;
   JTextField maxRedJTextField;
   JTextField minBlueJTextField;
   JTextField minGreenJTextField;
   JLabel minJLabel;
   JTextField minRedJTextField;
   JMenuItem mirrorJMenuItem;
   JButton okJButton;
   JMenuItem openImageJMenuItem;
   JMenu processingJMenu;
   JLabel redJLabel;
   JMenuItem scaleImagesJMenuItem;
   JMenuItem canvasImagesJMenuItem;
   JMenuItem createIconImagesJMenuItem;
   JLabel titleJLabel;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "FileJDialogListenerInterface") || JFrame::jimplements(jname);
   }

   void jfields_ImageToolJFrame()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ImageToolJFrame jinit_ImageToolJFrame_0()
   {
      JTextField jtemp1;
      JTextField jtemp2;
      JTextField jtemp3;
      JTextField jtemp4;
      JTextField jtemp5;
      JTextField jtemp6;
      jinit_JFrame_0();
      jfields_ImageToolJFrame();
      {
        CommonPhoneStrings commonPhoneStrings;
        this.initComponents();
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        this.setSize(640, 480);
        jtemp1 = this.getMaxRedJTextField();
        jtemp1.setText(JR_lit("255"));
        jtemp2 = this.getMaxGreenJTextField();
        jtemp2.setText(JR_lit("255"));
        jtemp3 = this.getMaxBlueJTextField();
        jtemp3.setText(JR_lit("255"));
        jtemp4 = this.getMinRedJTextField();
        jtemp4.setText(commonPhoneStrings.ZERO);
        jtemp5 = this.getMinGreenJTextField();
        jtemp5.setText(commonPhoneStrings.ZERO);
        jtemp6 = this.getMinBlueJTextField();
        jtemp6.setText(commonPhoneStrings.ZERO);
        this.fileJDialog = (FileJDialog { }).jinit_FileJDialog_0();
        this.fileJDialog.addFinishedListener(this);
      }
      return this;
   }
   void initComponents()
   {
        GroupLayout analysisActionJDialogLayout;
        this.analysisActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.colorRangeJLabel = (JLabel { }).jinit_JLabel_0();
        this.redJLabel = (JLabel { }).jinit_JLabel_0();
        this.minJLabel = (JLabel { }).jinit_JLabel_0();
        this.maxJLabel = (JLabel { }).jinit_JLabel_0();
        this.greenJLabel = (JLabel { }).jinit_JLabel_0();
        this.blueJLabel = (JLabel { }).jinit_JLabel_0();
        this.minRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.minBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.minGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.jPanel1 = (JPanel { }).jinit_JPanel_0();
        this.mainJMenuBar = (JMenuBar { }).jinit_JMenuBar_0();
        this.fileJMenu = (JMenu { }).jinit_JMenu_0();
        this.openImageJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.processingJMenu = (JMenu { }).jinit_JMenu_0();
        this.analyzeJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.generateSpriteSplitterMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.generateRotationMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.generateMirrorSpriteMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.generateRotationSpriteJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.createStripImageJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.mirrorJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.scaleImagesJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.canvasImagesJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.createIconImagesJMenuItem = (JMenuItem { }).jinit_JMenuItem_0();
        this.analysisActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(350, 250));
        this.titleJLabel.setText(JR_lit("              Color At Action Options            "));
        this.colorRangeJLabel.setText(JR_lit("Color Range"));
        this.redJLabel.setText(JR_lit("Red:"));
        this.minJLabel.setText(JR_lit("Minimum"));
        this.maxJLabel.setText(JR_lit("Maximum"));
        this.greenJLabel.setText(JR_lit("Green:"));
        this.blueJLabel.setText(JR_lit("Blue:"));
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        analysisActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.analysisActionJDialog.getContentPane());
        
        this.analysisActionJDialog.getContentPane().setLayout(analysisActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        analysisActionJDialogLayout.setHorizontalGroup(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().addContainerGap().add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(this.blueJLabel).add(this.greenJLabel).add(this.redJLabel).add(this.colorRangeJLabel)).add(29, 29, 29).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(org_jdesktop.layout.GroupLayout.TRAILING, this.minJLabel, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, 58, Short_MAX_VALUE).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.TRAILING, false).add(org_jdesktop.layout.GroupLayout.LEADING, this.minBlueJTextField).add(org_jdesktop.layout.GroupLayout.LEADING, this.minGreenJTextField).add(org_jdesktop.layout.GroupLayout.LEADING, this.minRedJTextField, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, 42, Short_MAX_VALUE).add(org_jdesktop.layout.GroupLayout.LEADING, this.okJButton))).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.TRAILING).add(org_jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.TRAILING, false).add(org_jdesktop.layout.GroupLayout.LEADING, this.maxRedJTextField).add(org_jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(1, 1, 1).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(this.maxBlueJTextField).add(this.maxGreenJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, 43, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE)))).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED, 17, Short_MAX_VALUE)).add(org_jdesktop.layout.GroupLayout.LEADING, this.maxJLabel, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, 61, Short_MAX_VALUE)).addContainerGap()).add(org_jdesktop.layout.GroupLayout.TRAILING, analysisActionJDialogLayout.createSequentialGroup().add(this.titleJLabel).add(25, 25, 25)))));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        analysisActionJDialogLayout.setVerticalGroup(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(this.titleJLabel).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.minJLabel).add(this.colorRangeJLabel).add(this.maxJLabel)).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.TRAILING).add(this.redJLabel).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.minRedJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxRedJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.TRAILING).add(this.greenJLabel).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.minGreenJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxGreenJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.TRAILING).add(this.blueJLabel).add(analysisActionJDialogLayout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.minBlueJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxBlueJTextField, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE))).add(16, 16, 16).add(this.okJButton).addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short_MAX_VALUE)));
        this.setDefaultCloseOperation(WindowConstants_EXIT_ON_CLOSE);
        
        this.getContentPane().setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.jPanel1.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        
        this.getContentPane().add(this.jPanel1);
        this.fileJMenu.setText(JR_lit("File"));
        this.fileJMenu.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.openImageJMenuItem.setText(JR_lit("Open"));
        this.openImageJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.fileJMenu.add(this.openImageJMenuItem);
        this.mainJMenuBar.add(this.fileJMenu);
        this.processingJMenu.setText(JR_lit("Processing"));
        this.processingJMenu.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.analyzeJMenuItem.setText(JR_lit("Image Analyze"));
        this.analyzeJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.analyzeJMenuItem);
        this.generateMirrorSpriteMenuItem.setText(JR_lit("Mirror Sprite Generator"));
        this.generateMirrorSpriteMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.generateMirrorSpriteMenuItem);
        this.generateRotationSpriteJMenuItem.setText(JR_lit("Rotation Sprite Generator"));
        this.generateRotationSpriteJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.generateRotationSpriteJMenuItem);
        this.generateSpriteSplitterMenuItem.setText(JR_lit("Sprite Splitter Generator"));
        this.generateSpriteSplitterMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.generateSpriteSplitterMenuItem);
        this.generateRotationMenuItem.setText(JR_lit("Rotate Image Generator"));
        this.generateRotationMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.generateRotationMenuItem);
        this.createStripImageJMenuItem.setText(JR_lit("Multi Image Unifier"));
        this.createStripImageJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.createStripImageJMenuItem);
        this.mirrorJMenuItem.setText(JR_lit("Mirror Image(s)"));
        this.mirrorJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.mirrorJMenuItem);
        this.scaleImagesJMenuItem.setText(JR_lit("Scale Image(s)"));
        this.scaleImagesJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.scaleImagesJMenuItem);
        this.canvasImagesJMenuItem.setText(JR_lit("Canvas Image(s)"));
        this.canvasImagesJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.canvasImagesJMenuItem);
        this.createIconImagesJMenuItem.setText(JR_lit("Create Icon Image(s)"));
        this.createIconImagesJMenuItem.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.processingJMenu.add(this.createIconImagesJMenuItem);
        this.mainJMenuBar.add(this.processingJMenu);
        this.setJMenuBar(this.mainJMenuBar);
        this.pack();
   }
   void createStripImageJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ImageUnifierJPanel imageUnifierJPanel;
            imageUnifierJPanel = (ImageUnifierJPanel { }).jinit_ImageUnifierJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(imageUnifierJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = imageUnifierJPanel;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("createStripImageJMenuItemActionPerformed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      ImageAnalysis jtemp71;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            ImageAnalysisResults * imageAnalysisResultsArray;
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("okJButtonActionPerformed"));
            jtemp71 = ImageAnalysis_getInstance();
            imageAnalysisResultsArray = jtemp71.process_2_BufferedImageAColorRangeInterface((void *)(this.imageProcessorInput.getBufferedImageArray()), this.getColorRangeInterface());
            this.jPanel1.removeAll();
            this.jPanel1.add((ImageAnalysisResultsJPanel { }).jinit_ImageAnalysisResultsJPanel_1((void *)(imageAnalysisResultsArray)));
            this.jPanel1.updateUI();
            this.analysisActionJDialog.setVisible(false);
            ImageToolJFrame_imageProcessorInputCompositeInterface = null;
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("okJButtonActionPerformed"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void processingJMenuActionPerformed(ActionEvent evt)
   {
   }
   void openImageJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("openImageJMenuItemActionPerformed"));
            this.fileJDialog.setVisible(true);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("openImageJMenuItemActionPerformed"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void onFiles(File * files)
   {
      File jtemp72;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            BufferedImage * bufferedImageArray;
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Reading ")), JR_ofInt(JR_len(files)))), JR_ofString(JR_lit(" files."))), this, JR_lit("onFiles"));
            Arrays_sort((void *)(files), null /* Java anonymous class of Comparator: not converted */);
            bufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), JR_len(files)));
            { int index; for (index = 0; index < JR_len(files); index++) {
                bufferedImageArray[index] = ImageIO_read(files[index]);
                if (bufferedImageArray[index] == null) {
                    jtemp72 = files[index];
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unable to read file: ")), JR_ofObject(jtemp72.getPath()))));
                }
            } }
            this.imageProcessorInput = (ImageProcessorInput { }).jinit_ImageProcessorInput_2((void *)(files), (void *)(bufferedImageArray));
            this.fileJDialog.setVisible(false);
            if (ImageToolJFrame_imageProcessorInputCompositeInterface != null) {
                ((void (*)(void *, void *))JR_method(ImageToolJFrame_imageProcessorInputCompositeInterface, "setImageProcessorInput"))(ImageToolJFrame_imageProcessorInputCompositeInterface, this.imageProcessorInput);
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onFiles"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   void fileJMenuActionPerformed(ActionEvent evt)
   {
   }
   void analyzeJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("analyzeJMenuItemActionPerformed"));
            this.analysisActionJDialog.setVisible(true);
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("analyzeJMenuItemActionPerformed"), e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   void generateRotationSpriteJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            RotationSpriteImageJPanel spriteImageJPanel;
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("generateRotationSpriteJMenuItemActionPerformed"));
            spriteImageJPanel = (RotationSpriteImageJPanel { }).jinit_RotationSpriteImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(spriteImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = spriteImageJPanel;
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateRotationSpriteJMenuItemActionPerformed"), e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   void generateSpriteSplitterMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            SpriteSplitterImageJPanel imageJPanel;
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("generateRotationSpriteJMenuItemActionPerformed"));
            imageJPanel = (SpriteSplitterImageJPanel { }).jinit_SpriteSplitterImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(imageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = imageJPanel;
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateRotationMenuItemActionPerformed"), e);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   void generateRotationMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            RotationImageJPanel rotationImageJPanel;
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("generateRotationSpriteJMenuItemActionPerformed"));
            rotationImageJPanel = (RotationImageJPanel { }).jinit_RotationImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(rotationImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = rotationImageJPanel;
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateRotationMenuItemActionPerformed"), e);
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   void scaleImagesJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            ResizeImageJPanel resizeImageJPanel;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("scaleImagesJMenuItemActionPerformed"));
            resizeImageJPanel = (ResizeImageJPanel { }).jinit_ResizeImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(resizeImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = resizeImageJPanel;
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("scaleImagesJMenuItemActionPerformed"), e);
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
   void createIconsJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry11;
            Throwable jrethrow11 = null;
            JR_push(&jtry11);
            if (setjmp(jtry11.buf) == 0) {
            CreateIconImagesJPanel createIconImagesJPanel;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("createIconsJMenuItemActionPerformed"));
            createIconImagesJPanel = (CreateIconImagesJPanel { }).jinit_CreateIconImagesJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(createIconImagesJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = createIconImagesJPanel;
            JR_pop(&jtry11);
            } else {
            Throwable jcaught11 = jtry11.exception;
            if (JR_isA(jcaught11, class(Exception))) {
            Exception e = (Exception)jcaught11;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("scaleImagesJMenuItemActionPerformed"), e);
            }
            else jrethrow11 = jcaught11;
            }
            if (jrethrow11 != null) JR_throw(jrethrow11);
        }
   }
   void canvasImagesJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry12;
            Throwable jrethrow12 = null;
            JR_push(&jtry12);
            if (setjmp(jtry12.buf) == 0) {
            CanvasImageJPanel resizeImageJPanel;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("canvasImagesJMenuItemActionPerformed"));
            resizeImageJPanel = (CanvasImageJPanel { }).jinit_CanvasImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(resizeImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = resizeImageJPanel;
            JR_pop(&jtry12);
            } else {
            Throwable jcaught12 = jtry12.exception;
            if (JR_isA(jcaught12, class(Exception))) {
            Exception e = (Exception)jcaught12;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("scaleImagesJMenuItemActionPerformed"), e);
            }
            else jrethrow12 = jcaught12;
            }
            if (jrethrow12 != null) JR_throw(jrethrow12);
        }
   }
   void generateMirrorSpriteMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry13;
            Throwable jrethrow13 = null;
            JR_push(&jtry13);
            if (setjmp(jtry13.buf) == 0) {
            MirrorSpriteImageJPanel spriteImageJPanel;
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("generateMirrorSpriteJMenuItemActionPerformed"));
            spriteImageJPanel = (MirrorSpriteImageJPanel { }).jinit_MirrorSpriteImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(spriteImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = spriteImageJPanel;
            JR_pop(&jtry13);
            } else {
            Throwable jcaught13 = jtry13.exception;
            if (JR_isA(jcaught13, class(Exception))) {
            Exception e = (Exception)jcaught13;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateMirrorSpriteJMenuItemActionPerformed"), e);
            }
            else jrethrow13 = jcaught13;
            }
            if (jrethrow13 != null) JR_throw(jrethrow13);
        }
   }
   void mirrorJMenuItemActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry14;
            Throwable jrethrow14 = null;
            JR_push(&jtry14);
            if (setjmp(jtry14.buf) == 0) {
            MirrorImageJPanel mirrorImageJPanel;
            this.logUtil.putF(JR_lit("Starting"), this, JR_lit("generateMirrorJMenuItemActionPerformed"));
            mirrorImageJPanel = (MirrorImageJPanel { }).jinit_MirrorImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(mirrorImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame_imageProcessorInputCompositeInterface = mirrorImageJPanel;
            JR_pop(&jtry14);
            } else {
            Throwable jcaught14 = jtry14.exception;
            if (JR_isA(jcaught14, class(Exception))) {
            Exception e = (Exception)jcaught14;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateMirrorJMenuItemActionPerformed"), e);
            }
            else jrethrow14 = jcaught14;
            }
            if (jrethrow14 != null) JR_throw(jrethrow14);
        }
   }
   JObject getColorRangeInterface()
   {
      Integer jtemp73;
      JTextField jtemp74;
      Integer jtemp75;
      JTextField jtemp76;
      Integer jtemp77;
      JTextField jtemp78;
      Integer jtemp79;
      JTextField jtemp80;
      Integer jtemp81;
      JTextField jtemp82;
      Integer jtemp83;
      JTextField jtemp84;
        JObject colorRangeInterface;
        colorRangeInterface = ((JObject)((ColorRange { }).jinit_ColorRange_0()));
        jtemp74 = this.getMinRedJTextField();
        jtemp73 = (Integer { }).jinit_Integer_1_String(jtemp74.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMinRed"))(colorRangeInterface, jtemp73.intValue());
        jtemp76 = this.getMaxRedJTextField();
        jtemp75 = (Integer { }).jinit_Integer_1_String(jtemp76.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMaxRed"))(colorRangeInterface, jtemp75.intValue());
        jtemp78 = this.getMinGreenJTextField();
        jtemp77 = (Integer { }).jinit_Integer_1_String(jtemp78.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMinGreen"))(colorRangeInterface, jtemp77.intValue());
        jtemp80 = this.getMaxGreenJTextField();
        jtemp79 = (Integer { }).jinit_Integer_1_String(jtemp80.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMaxGreen"))(colorRangeInterface, jtemp79.intValue());
        jtemp82 = this.getMinBlueJTextField();
        jtemp81 = (Integer { }).jinit_Integer_1_String(jtemp82.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMinBlue"))(colorRangeInterface, jtemp81.intValue());
        jtemp84 = this.getMaxBlueJTextField();
        jtemp83 = (Integer { }).jinit_Integer_1_String(jtemp84.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMaxBlue"))(colorRangeInterface, jtemp83.intValue());
        return colorRangeInterface;
   }
   virtual JTextField getMaxBlueJTextField()
   {
        return this.maxBlueJTextField;
   }
   virtual void setMaxBlueJTextField(JTextField maxBlueJTextField)
   {
        this.maxBlueJTextField = this.maxBlueJTextField;
   }
   virtual JTextField getMaxGreenJTextField()
   {
        return this.maxGreenJTextField;
   }
   virtual void setMaxGreenJTextField(JTextField maxGreenJTextField)
   {
        this.maxGreenJTextField = this.maxGreenJTextField;
   }
   virtual JTextField getMaxRedJTextField()
   {
        return this.maxRedJTextField;
   }
   virtual void setMaxRedJTextField(JTextField maxRedJTextField)
   {
        this.maxRedJTextField = this.maxRedJTextField;
   }
   virtual JTextField getMinBlueJTextField()
   {
        return this.minBlueJTextField;
   }
   virtual void setMinBlueJTextField(JTextField minBlueJTextField)
   {
        this.minBlueJTextField = this.minBlueJTextField;
   }
   virtual JTextField getMinGreenJTextField()
   {
        return this.minGreenJTextField;
   }
   virtual void setMinGreenJTextField(JTextField minGreenJTextField)
   {
        this.minGreenJTextField = this.minGreenJTextField;
   }
   virtual JTextField getMinRedJTextField()
   {
        return this.minRedJTextField;
   }
   virtual void setMinRedJTextField(JTextField minRedJTextField)
   {
        this.minRedJTextField = this.minRedJTextField;
   }
};

JObject ImageToolJFrame_imageProcessorInputCompositeInterface = null;

void ImageToolJFrame_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


