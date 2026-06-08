package com.createpsifix;

import net.minecraftforge.fml.common.Mod;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

@Mod("createpsifix")
public class CreatePSIFix {
    public static final String MOD_ID = "createpsifix";
    public static final Logger LOGGER = LogManager.getLogger();

    public CreatePSIFix() {
        LOGGER.info("Create PSI Fix initialized - Fixing portable storage interface train detection");
    }
}
