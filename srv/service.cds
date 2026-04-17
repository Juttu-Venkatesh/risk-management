using {riskmanagement as rm} from '../db/schema';

@path: 'service/risk'

service RiskService {

    @odata.draft.enabled
    entity Risks       as
        projection on rm.Risks {
            *,
          virtual null as statusCriticality : Integer
        };

    annotate Risks with @odata.draft.enabled;

    //@odata.draft.enabled
    entity Mitigations as projection on rm.Mitigations;

    annotate Mitigations with @odata.draft.enabled;

}
