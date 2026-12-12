import "@typespec/http";
import "@typespec/openapi";
import "./felles.tsp";

using Http;

interface VarselbrevApi {
    @post
    @route("/varselbrev/svg")
    @parameterVisibility(Lifecycle.Create)
    lagSvgVarselbrev(@body body: VarselbrevData): bytes;

}

model NyVarselbrevData {
    ...VarselbrevRedigerbareData;
    brevGjelder: Brevmottaker;
    sendtDato: plainDate;
    ytelse: Ytelse;
    signatur: Signatur;

    @visibility(Lifecycle.Create, Lifecycle.Read)
    bunntekster: Standardtekst[];

    @visibility(Lifecycle.Create, Lifecycle.Read)
    saksnummer: string;
}

model VarselbrevData{
    hovedavsnitt: HovedavsnittVarselbrev;
    underavsnitt: Array<UnderavsnittElement>;
    brevGjelder: Brevmottaker;
    signatur: Signatur;
    sendtDato: plainDate;
    saksnummer: string;
}

model HovedavsnittVarselbrev {
    @minLength(3)
    @maxLength(300)
    tittel: string;
    innhold: Array<string>;
}

model VarselbrevRedigerbareData {
    hovedavsnitt: Hovedavsnitt;
    avsnitt: Avsnitt[] | null;

    @visibility(Lifecycle.Read)
    sistOppdatert: utcDateTime;
}
